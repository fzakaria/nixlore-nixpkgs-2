From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox-unwrapped times out on Hydra for aarch64-linux
Date: Sat, 03 Jul 2021 11:04:23 +0000
Message-ID: <129115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129115
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
See https://hydra.nixos.org/job/nixpkgs/trunk/firefox-unwrapped.aarch64-linux and https://hydra.nixos.org/build/146893853

**Expected behavior**
Optimally it would be built by Hydra since it would take ages for most aarch64-linux users to build.

**Notify maintainers**
@edolstra @lovesegfault @mweinelt 

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/129115
