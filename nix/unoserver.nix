{
  lib,
  fetchPypi,
  libreoffice-unwrapped,
  # must be the python that libreoffice was built with, for the `uno` module
  python3Packages ? libreoffice-unwrapped.python.pkgs,
}:
python3Packages.buildPythonApplication rec {
  pname = "unoserver";
  version = "3.7";
  pyproject = true;

  src = fetchPypi {
    inherit pname version;
    hash = "sha256-sF+VeFBqxzdK4bMUw6eVKGNsVCrHgiCpzpkRBYTKQks=";
  };

  build-system = [python3Packages.setuptools];

  makeWrapperArgs = [
    "--prefix"
    "PYTHONPATH"
    ":"
    "${libreoffice-unwrapped}/lib/libreoffice/program"
    "--set-default"
    "URE_BOOTSTRAP"
    "vnd.sun.star.pathname:${libreoffice-unwrapped}/lib/libreoffice/program/fundamentalrc"
  ];

  # the tests need a running libreoffice
  doCheck = false;

  meta = {
    description = "Server for file conversions with LibreOffice";
    homepage = "https://github.com/unoconv/unoserver";
    license = lib.licenses.mit;
    platforms = lib.platforms.linux;
    mainProgram = "unoserver";
  };
}
