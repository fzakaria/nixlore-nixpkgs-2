From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pypy should support aarch64-linux, but doesn't
Date: Wed, 18 Nov 2020 03:47:34 +0000
Message-ID: <104123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104123
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Both `pypy3` and `pypy2` should, as of 7.1.1(https://morepypy.blogspot.com/2019/07/pypy-jit-for-aarch64.html) support the `aarch64-linux` platform.

We, however, do not have that platform enabled.

**Notify maintainers**

@andersk
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: pypy3, pypy2
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104123
