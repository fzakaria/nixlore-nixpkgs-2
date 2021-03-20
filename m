From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.setuptools: bootstrapping changed
Date: Sat, 20 Mar 2021 09:01:44 +0000
Message-ID: <117014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117014
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
As of 53.0.0 the bootstrap.py has been removed. Building entirely from source (non-wheels) is going to be challenging now.
- https://github.com/pypa/setuptools/blob/main/CHANGES.rst#v5300
- https://github.com/pypa/setuptools/issues/1527
- https://github.com/pypa/setuptools/pull/2543

**Notify maintainers**
cc @jonringer @dotlambda

---
GitHub: https://github.com/NixOS/nixpkgs/issues/117014
