# Lab 11 — Configuration and Deployment Tools

**AliRida Awad · EECE 435L**

Both console programs print `Hello, World from AliRida_Awad!` and return
zero on success. Run the examples from the extracted source directory.

## Compile and run on Linux

```sh
gcc -std=c11 -O2 -Wall -Wextra -Werror helloworld.c -o helloworld
./helloworld
```

Build the amd64 Debian package with GCC, Bash and dpkg:

```sh
./build-deb.sh
dpkg-deb -I ../helloworld_AliRida_Awad.deb
sudo dpkg -i ../helloworld_AliRida_Awad.deb
dpkg -l helloworld
/usr/local/bin/helloworld
sudo dpkg -r helloworld
```

The maintainer address uses the reserved `example.invalid` domain because
the student's AUB email was unavailable. To use an actual address, edit
`Maintainer` in `control` and rebuild the DEB.

## Compile and package for Windows

From an x64 Visual Studio Developer Command Prompt:

```bat
cl /nologo /c /O2 /GS- /W4 helloworld.cpp
link /nologo /machine:x64 /subsystem:console /entry:hello_start /nodefaultlib helloworld.obj kernel32.lib
helloworld.exe
```

The executable uses the Windows console API and needs no Visual C++ runtime.
To cross-compile and build the MSI on Linux, install Clang, LLVM tools
(`llvm-dlltool` and `lld-link`), and msitools' `wixl`. Run `./build-msi.sh`.
The WiX project expects the executable, README and user guide next to
`HelloWorld.wxs` during the build.

In an elevated Windows Command Prompt opened in the package folder:

```bat
msiexec /i helloworld_AliRida_Awad.msi /qb
"%ProgramFiles%\Hello World AliRida Awad\helloworld.exe"
appwiz.cpl
```

Programs and Features shows **Hello World - AliRida Awad**, version **1.0.0**.
Capture the installer dialog while it is visible, the installed entry, and
the command window with the greeting. Use Programs and Features to uninstall.

## Optional RPM

On x86-64 Fedora or a compatible system with GCC and rpmbuild, run
`./build-rpm.sh`. Inspect the package with
`rpm -qip ../helloworld_AliRida_Awad.x86_64.rpm` and
`rpm -qlp ../helloworld_AliRida_Awad.x86_64.rpm`.

## Discussion

- **MSI.** Windows Installer uses the Product properties for the product
  name, manufacturer and version. The Complete feature groups three
  components. Windows Installer tracks each component by its GUID and uses
  its file key path when checking whether it is installed. Directory records
  place the executable under 64-bit Program Files and both documentation
  files in its `docs` subdirectory.
- **DEB.** The archive contains the format version (`debian-binary`),
  package metadata (`control.tar.*`) and the installed files (`data.tar.*`).
  The `control` file identifies the package and version, lists the target
  architecture and dependency, and supplies its maintainer and description.
  dpkg reads this metadata to check compatibility and record installation.
  The lab layout puts the executable in `/usr/local/bin` and the docs in
  `/usr/share/doc/helloworld`.
- **RPM.** The spec declares the package name, version, release and
  architecture. `%prep` unpacks the source archive, `%install` stages
  the files under the package build root, and `%files` lists the paths
  RPM owns. The archived executable contains x86-64 machine code, so the
  spec restricts the build architecture to x86-64.
