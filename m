From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: phpstorm: Doesnt uses Jetbrains JRE
Date: Fri, 22 Oct 2021 08:56:55 +0000
Message-ID: <142550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142550
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
PhpStorm warns about that the Jetbrains JRE is not used

### Steps To Reproduce
- Install jetbrains.phpstorm
- Open it
- See the warning

### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
![image](https://user-images.githubusercontent.com/6224096/138425158-9110a12b-635c-43bf-b70b-e46352d1f11b.png)

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.12, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11pre323790.5f0194220f2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: jetbrains.phpstorm
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142550
