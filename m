From: "maxeonyx" <maxeonyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update request: pythonPackages.debugpy
Date: Sun, 17 Sep 2023 21:41:09 +0000
Message-ID: <255758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255758
X-GitHub-Login: maxeonyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
debugpy is an implementation of the Debug Adapter Protocol for Python.

**Metadata**

homepage URL: https://pypi.org/project/debugpy/
source URL: https://github.com/microsoft/debugpy
license: mit
platforms: unix, linux, darwin

**Update details**

Upstream has updated and has changed the supported python versions. The [issue mentioned in the code](https://github.com/microsoft/debugpy/issues/1107) has been fixed.

v 1.7.0 Adds 3.11 support https://github.com/microsoft/debugpy/releases/tag/v1.7.0'
v 1.8.0 Drops 3.7 Support https://github.com/microsoft/debugpy/releases/tag/v1.8.0

See the nix package definition here
https://github.com/NixOS/nixpkgs/blob/b6fb0591e004cb6ffa47ab4edee06da8a38f9500/pkgs/development/python-modules/debugpy/default.nix#L25-L30

---
GitHub: https://github.com/NixOS/nixpkgs/issues/255758
