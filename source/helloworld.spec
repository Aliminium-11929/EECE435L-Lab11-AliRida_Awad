%global debug_package %{nil}

Name:           helloworld
Version:        1.0
Release:        1%{?dist}
Summary:        Lab 11 Hello World console application
License:        LicenseRef-Lab-Exercise
Source0:        %{name}-%{version}.tar.gz
ExclusiveArch:  x86_64

%description
Prints the greeting from AliRida_Awad and includes a README and user guide.

%prep
%setup -q

%install
install -Dpm 0755 helloworld %{buildroot}/usr/local/bin/helloworld
install -Dpm 0644 README.md %{buildroot}%{_docdir}/%{name}/README.md
install -Dpm 0644 user_guide.txt %{buildroot}%{_docdir}/%{name}/user_guide.txt

%files
/usr/local/bin/helloworld
%dir %{_docdir}/%{name}
%doc %{_docdir}/%{name}/README.md
%doc %{_docdir}/%{name}/user_guide.txt

%changelog
* Fri Nov 27 2026 AliRida Awad - 1.0-1
- Package the Lab 11 console application and documentation.
