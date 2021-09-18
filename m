From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python39Packages.spacy: fails build: ERROR: No matching distribution found for typer<0.4.0,>=0.3.0
Date: Sat, 18 Sep 2021 06:54:20 +0000
Message-ID: <138371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138371
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python39Packages.spacy fails build as: https://hydra.nixos.org/build/153556141
```
ERROR: Could not find a version that satisfies the requirement typer<0.4.0,>=0.3.0 (from spacy) (from versions: none)
ERROR: No matching distribution found for typer<0.4.0,>=0.3.0
```
### Notify maintainers

@sdll

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: python39Packages.spacy
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138371
