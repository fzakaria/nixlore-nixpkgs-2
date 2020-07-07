From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: brasero: displays generinc icon when Alt-Tab'ing in Gnome
Date: Tue, 07 Jul 2020 14:26:23 +0000
Message-ID: <92585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92585
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

Gnome displays the wrong icon for brasero when Alt-Tabb'ing

**To Reproduce**
Steps to reproduce the behavior:
1. Open brasero
2. Press Alt-Tab
3. Notice missing icon and wrong name

**Expected behavior**
I expect the regular brasero icon to be displayed and the name brasero to appear instead of ".brasero-wrapper"

**Screenshots**
If applicable, add screenshots to help explain your problem.

https://imgur.com/a/2i6l2hM

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

Gnome issue.
@jtojnar @worldofpeace @hedning

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/92585
