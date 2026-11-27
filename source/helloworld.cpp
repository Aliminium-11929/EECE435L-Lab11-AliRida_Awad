// Import the three Win32 functions used by this console program.
extern "C" {
__declspec(dllimport) void* __stdcall GetStdHandle(unsigned long kind);
__declspec(dllimport) int __stdcall WriteFile(
    void* handle, const void* data, unsigned long size,
    unsigned long* written, void* overlapped);
__declspec(dllimport) __declspec(noreturn) void __stdcall ExitProcess(
    unsigned int status);
}

extern "C" void hello_start()
{
    const char greeting[] = "Hello, World from AliRida_Awad!\r\n";
    const unsigned long size = sizeof greeting - 1;
    constexpr unsigned long standard_output = static_cast<unsigned long>(-11);
    unsigned long written = 0;
    const int success = WriteFile(
        GetStdHandle(standard_output), greeting, size, &written, nullptr);
    ExitProcess(success && written == size ? 0 : 1);
}
