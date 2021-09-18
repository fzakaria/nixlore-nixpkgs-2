From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python39Packages.ansible-runner fails build/test: === 91 failed, 1837 passed
Date: Sat, 18 Sep 2021 08:54:30 +0000
Message-ID: <138381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138381
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python39Packages.ansible-runner` fails build as: https://hydra.nixos.org/build/153550048

```
...
=== 91 failed, 1837 passed, 18 skipped, 52 deselected, 2 warnings in 12.38s ====
```

### Notify maintainers

@costrouc 

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: python39Packages.ansible-runner
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138381
