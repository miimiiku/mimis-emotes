// songpace.inc: a looping song played faster or slower without changing its pitch, kept in step with the dance. Only used while "Emote speed" is not 100 %.
// How: the song is cut into pieces of 25 ms that are laid over each other closer together or further apart (WSOLA). Every piece may move by up to 12 ms to where
// it fits best on what was just heard, so nothing clicks. Eight pieces (0.2 s) are always waiting in Windows' queue. All of it runs on the sound thread.
struct Pace {                                                   // the piece maker, no Windows in here
    const int16_t* s = nullptr; size_t frames = 0; int ch = 0, hop = 0, reach = 0; double want = 0; long long last = 0; std::vector<int16_t> prev, cand; std::vector<float> a, b;
    void start(const int16_t* pcm, size_t n, int c, int hz, size_t at) { s = pcm; frames = n; ch = c; hop = hz / 40; reach = hz * 12 / 1000; want = double(at); last = (long long)at - hop; prev.resize(size_t(hop * ch)); cand.resize(size_t((hop + 2 * reach) * ch)); a.resize(size_t(hop)); b.resize(size_t(hop + 2 * reach)); }
    void get(long long at, int n, int16_t* o) const {           // from the loop
        long long i = at % (long long)frames; if (i < 0) i += (long long)frames;
        while (n > 0) { const int k = int(std::min<long long>(n, (long long)frames - i)); std::memcpy(o, s + size_t(i) * size_t(ch), size_t(k * ch) * 2); o += k * ch; n -= k; i = 0; }
    }
    void mono(const int16_t* p, int n, float* o) const { if (ch == 1) for (int i = 0; i < n; ++i) o[i] = p[i]; else for (int i = 0; i < n; ++i) o[i] = float(int(p[2 * i]) + p[2 * i + 1]); }
    float fit(int at, int step) const { float x = 0, e = 1; const float* q = b.data() + at; for (int i = 0; i < hop; i += step) { x += a[size_t(i)] * q[i]; e += q[i] * q[i]; } return x / std::sqrt(e); }
    long long next(double speed, int16_t* o) {                  // writes hop frames, returns where in the song they begin
        const long long mid = (long long)std::floor(want + .5), go = last + hop; long long at = mid; get(go, hop, prev.data()); want += hop * speed;
        if (mid != go) {
            get(mid - reach, hop + 2 * reach, cand.data()); mono(prev.data(), hop, a.data()); mono(cand.data(), hop + 2 * reach, b.data());
            int best = reach; float top = fit(reach, 4) ; for (int i = 0; i <= 2 * reach; i += 4) { const float f = fit(i, 4); if (f > top) { top = f; best = i; } }
            const int lo = std::max(0, best - 3), hi = std::min(2 * reach, best + 3); top = -1e30f; for (int i = lo; i <= hi; ++i) { const float f = fit(i, 1); if (f > top) { top = f; best = i; } }
            at = mid - reach + best;
        }
        last = at; if (at == go) { std::memcpy(o, prev.data(), prev.size() * 2); return at; }      // goes on where it was: nothing to blend
        get(at, hop, cand.data()); for (int i = 0; i < hop; ++i) { const float u = .5f - .5f * std::cos(3.14159265f * (float(i) + .5f) / float(hop)); for (int c = 0; c < ch; ++c) { const size_t k = size_t(i * ch + c); o[k] = int16_t(std::lrintf(float(prev[k]) + (float(cand[k]) - float(prev[k])) * u)); } }
        return at;
    }
};
struct PacePlayer {
    enum { N = 8, KEEP = 32 }; HWAVEOUT out = nullptr; WAVEHDR h[N]{}; WAVEFORMATEX w{}; std::vector<int16_t> mem; Pace p; uint64_t made = 0; long long from[KEEP + 1]{}; double err = 0, base = -1;      // base: how far the song is ahead of the dance, in frames
    void close() { if (!out) return; waveOutReset(out); for (WAVEHDR& x : h) LoopPlayer::stop_one(out, x); waveOutClose(out); out = nullptr; }
    MMRESULT feed(double speed) {
        for (int n = 0; n < N; ++n) { WAVEHDR& x = h[made % N]; if (x.dwFlags & WHDR_INQUEUE) return 0;
            from[made % KEEP] = p.next(speed, reinterpret_cast<int16_t*>(x.lpData)); const MMRESULT e = waveOutWrite(out, &x, sizeof x); if (e) return e; ++made; }
        return 0;
    }
    MMRESULT play(const int16_t* s, size_t n, int ch, int hz, size_t at, double speed) {
        close(); if (!n) return 1; w = WAVEFORMATEX{}; w.wFormatTag = WAVE_FORMAT_PCM; w.nChannels = WORD(ch); w.nSamplesPerSec = DWORD(hz); w.wBitsPerSample = 16; w.nBlockAlign = WORD(ch * 2); w.nAvgBytesPerSec = w.nSamplesPerSec * w.nBlockAlign;
        MMRESULT e = waveOutOpen(&out, WAVE_MAPPER, &w, 0, 0, CALLBACK_NULL); if (e) { out = nullptr; return e; }
        p.start(s, n, ch, hz, at % n); made = 0; err = 0; const size_t z = size_t(p.hop * ch); mem.assign(z * N, 0);
        for (int i = 0; i < N && !e; ++i) { h[i] = WAVEHDR{}; h[i].lpData = reinterpret_cast<LPSTR>(mem.data() + z * size_t(i)); h[i].dwBufferLength = DWORD(z * 2); e = waveOutPrepareHeader(out, &h[i], sizeof h[i]); }
        if (!e) e = feed(speed); if (e) close(); return e;
    }
    double heard() const {                                      // the place in the song that is being heard now
        const double at = double(p.last) + p.hop; if (!out || !made) return at; MMTIME t{}; t.wType = TIME_SAMPLES; if (waveOutGetPosition(out, &t, sizeof t)) return at;
        const uint32_t f = t.wType == TIME_SAMPLES ? t.u.sample : t.wType == TIME_BYTES ? t.u.cb / w.nBlockAlign : t.wType == TIME_MS ? uint32_t(uint64_t(t.u.ms) * w.nSamplesPerSec / 1000) : 0;
        const uint64_t k = f / uint32_t(p.hop); if (k >= made) return at; if (made - k > KEEP) return at; return double(from[k % KEEP]) + f % uint32_t(p.hop);
    }
    size_t spot() const { const double n = double(p.frames); double x = std::fmod(heard(), n); if (x < 0) x += n; return size_t(x) % p.frames; }
    static double wrap(double x, double n) { x = std::fmod(x, n); return x > n / 2 ? x - n : x < -n / 2 ? x + n : x; }
    // Every 15 ms. dance: seconds the dance has moved on since the emote began, -1 = not running yet. The song follows it: a few per cent faster or slower, too little to notice.
    MMRESULT tick(double speed, double dance) {
        if (!out) return 0; const double hz = w.nSamplesPerSec, n = double(p.frames);
        if (dance >= 0) {
            if (base < 0) { if (dance > .3) { base = std::fmod(heard() - dance * hz, n); if (base < 0) base += n; err = 0; } }
            else { const double e = wrap(dance * hz + base - heard(), n) / hz; if (std::fabs(e) > .3) { p.want += e * hz; err = 0; for (uint64_t k = 0; k < KEEP; ++k) from[k] += (long long)(e * hz); }      // the game stood still for a moment
                   else err += (e - err) * .05; }
        }
        return feed(speed * (1 + std::max(-.03, std::min(.03, err * .5))));
    }
};
