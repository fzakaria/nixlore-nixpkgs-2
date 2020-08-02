From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonPackages.uranium name squatted by Ultimakers Uranium package
Date: Sun, 02 Aug 2020 01:20:29 +0000
Message-ID: <94498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94498
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The python package name uranium has been squatted by the package of the same name from Ultimaker.

IMO the ultimaker package should be renamed to ultimaker-uranium, since the pypi name should take precedence.

**Expected behavior**
Pypi should be the authoritative place for package names

**Notify maintainers**

 @abbradar @gebner

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: pythonPackages.uranium
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94498
