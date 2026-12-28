#include "../crowdcore.h"

#include <filesystem>
#include <fstream>
#include <iomanip>
#include <iostream>
#include <stdexcept>

namespace fs = std::filesystem;

constexpr std::uintmax_t max_clip_bytes = 28 + 48 * 128 + 28ull * 128 * 20000;

std::vector<char> read_clip(const fs::path& path) {
    std::ifstream file(path, std::ios::binary | std::ios::ate);
    if (!file) {
        throw std::runtime_error("could not open clip");
    }
    const auto size = file.tellg();
    if (size < 24 || static_cast<std::uintmax_t>(size) > max_clip_bytes) {
        throw std::runtime_error("invalid clip size");
    }
    std::vector<char> bytes(static_cast<std::size_t>(size));
    if (!file.seekg(0).read(bytes.data(), static_cast<std::streamsize>(bytes.size()))) {
        throw std::runtime_error("could not read entire clip");
    }
    return bytes;
}

void verify_clip(const fs::path& path) {
    const auto bytes = read_clip(path);
    crowd::Clip clip;
    if (!clip.load(bytes.data(), bytes.size())) {
        throw std::runtime_error("unsupported or malformed EWAN clip");
    }

    const crowd::Clip::At midpoint = clip.at(clip.length() * 0.5f);
    for (int bone = 0; bone < clip.b; ++bone) {
        const auto rotation = clip.turn(midpoint, bone);
        if (std::abs(crowd::dot(rotation, rotation) - 1.0f) > 0.001f) {
            throw std::runtime_error("sampled rotation is not normalized");
        }
    }

    std::wcout << path.filename().wstring() << L"  " << clip.n << L" frames, "
               << clip.b << L" bones, " << clip.fps << L" fps, "
               << std::fixed << std::setprecision(3) << clip.length() << L" s\n";
}

int wmain(int argc, wchar_t** argv) {
    if (argc != 2) {
        std::wcerr << L"Usage: ewan-check.exe <file.ewan | directory>\n";
        return 2;
    }

    try {
        const fs::path path(argv[1]);
        if (!fs::is_directory(path)) {
            verify_clip(path);
            return 0;
        }

        unsigned accepted = 0;
        unsigned rejected = 0;
        for (const auto& entry : fs::directory_iterator(path)) {
            if (!entry.is_regular_file() || entry.path().extension() != L".ewan") {
                continue;
            }
            try {
                verify_clip(entry.path());
                ++accepted;
            } catch (const std::exception& error) {
                std::wcerr << entry.path().filename().wstring() << L": " << error.what() << L'\n';
                ++rejected;
            }
        }
        std::wcout << accepted << L" accepted, " << rejected << L" rejected\n";
        return rejected == 0 && accepted != 0 ? 0 : 1;
    } catch (const std::exception& error) {
        std::cerr << error.what() << '\n';
        return 1;
    }
}
