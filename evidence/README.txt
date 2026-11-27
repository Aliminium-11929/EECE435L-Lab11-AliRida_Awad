Lab 11 verification evidence

01 shows dpkg-deb building and inspecting the submitted package.
02 shows dpkg installing, listing, running and removing the package in an
   isolated Debian 12 environment. The path-include option overrides the
   documentation filter in the Debian slim image.
03 shows wixl building the submitted MSI and msiinfo reading its properties.
04 shows installation in a fresh Wine 11.22 prefix, the installed executable
   printing the greeting, and its Windows Installer registry entry under Wine.
05 shows the entry in Wine's Add/Remove Programs control panel.

The handout calls for native Windows screenshots. See the source README for
the commands to reproduce the installer dialog, Programs and Features entry,
and greeting on a native Windows system.
