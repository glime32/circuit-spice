Name:           circuit-spice
Version:        1.1.0
Release:        1%{?dist}
Summary:        Small SPICE-like circuit simulator in pure Python
License:        MIT
URL:            https://github.com/glime32/circuit-spice
Source0:        %{url}/releases/download/v%{version}/%{name}-%{version}.tar.gz
BuildArch:      noarch
BuildRequires:  python3
Requires:       python3

%description
Simulates electrical circuits described in a netlist file: operating point,
DC sweep, transient and AC analyses, with terminal and SVG plots.

%prep
%autosetup
sed -i '1s|.*|#!/usr/bin/python3|' circuit.py

%check
python3 tests.py

%install
install -Dm755 circuit.py %{buildroot}%{_bindir}/circuit-spice
install -Dm644 -t %{buildroot}%{_datadir}/%{name}/exemples exemples/*.cir

%files
%license LICENSE
%doc README.md README.fr.md
%{_bindir}/circuit-spice
%{_datadir}/%{name}

%changelog
* Sat Jan 02 2027 glime32 <205535516+glime32@users.noreply.github.com> - 1.1.0-1
- First package
