// loopplay.inc: a looping song on waveOut that can stand still and go on from the same spot.
// waveOutPause/Restart did not bring a looped song back in the game, so a pause notes the spot and closes the device, and going on
// opens it again: first the rest of the song from that spot, then the whole song in a loop.
struct LoopPlayer {
    HWAVEOUT out = nullptr; WAVEHDR a{}, b{}; WAVEFORMATEX w{}; int16_t* pcm = nullptr; size_t frames = 0; size_t from = 0;     // from: frame this opening began at
    static void stop_one(HWAVEOUT o, WAVEHDR& h) { if (h.dwFlags & WHDR_PREPARED) waveOutUnprepareHeader(o, &h, sizeof h); h = WAVEHDR{}; }
    void close() { if (!out) return; waveOutReset(out); stop_one(out, a); stop_one(out, b); waveOutClose(out); out = nullptr; }
    MMRESULT put(WAVEHDR& h, size_t at, size_t n, bool loop) {
        h = WAVEHDR{}; h.lpData = reinterpret_cast<LPSTR>(pcm + at * w.nChannels); h.dwBufferLength = DWORD(n * w.nBlockAlign);
        MMRESULT e = waveOutPrepareHeader(out, &h, sizeof h); if (e) return e;
        if (loop) { h.dwFlags |= WHDR_BEGINLOOP | WHDR_ENDLOOP; h.dwLoops = 0xFFFFFFFF; }                                        // loops by itself, no gap
        return waveOutWrite(out, &h, sizeof h);
    }
    MMRESULT play(int16_t* samples, size_t n, int ch, int hz, size_t at) {
        close(); pcm = samples; frames = n; from = n ? at % n : 0; w = WAVEFORMATEX{}; w.wFormatTag = WAVE_FORMAT_PCM; w.nChannels = WORD(ch); w.nSamplesPerSec = DWORD(hz);
        w.wBitsPerSample = 16; w.nBlockAlign = WORD(ch * 2); w.nAvgBytesPerSec = w.nSamplesPerSec * w.nBlockAlign;
        MMRESULT e = waveOutOpen(&out, WAVE_MAPPER, &w, 0, 0, CALLBACK_NULL); if (e) { out = nullptr; return e; }
        if (from) e = put(a, from, n - from, false);
        if (!e) e = put(b, 0, n, true);
        if (e) close();
        return e;
    }
    size_t spot() {                                             // frame that is being heard now
        if (!out || !frames) return from; MMTIME t{}; t.wType = TIME_SAMPLES; if (waveOutGetPosition(out, &t, sizeof t)) return from;
        const uint64_t f = t.wType == TIME_SAMPLES ? t.u.sample : t.wType == TIME_BYTES ? t.u.cb / w.nBlockAlign : t.wType == TIME_MS ? uint64_t(t.u.ms) * w.nSamplesPerSec / 1000 : 0;
        return size_t((from + f) % frames);
    }
};
