From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam not updated
Date: Mon, 18 Jul 2022 05:00:30 +0000
Message-ID: <181904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181904
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Steam shows me updates and i can download them, but after restarting Steam, i still have the old version from 16. Dec. 2021.

![Screenshot from 2022-07-18 06-55-12](https://user-images.githubusercontent.com/91113/179447563-9bc47b4d-873d-4654-a08f-f14b7b6149ef.png)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open Steam
2. See version in Help menu, About
3. Click Steam in menu, Check for updates
4. Click Restart Steam

![Screenshot from 2022-07-18 06-56-22](https://user-images.githubusercontent.com/91113/179447752-8fb2d19c-4742-469e-878a-8e0823e483a5.png)

6. Check version again and see that it's still the same

### Expected behavior

Steam can update itself. I think that worked before.

(Or is the steam client executed from nix store?)

### Additional context
Add any other context about the problem here.

### Notify maintainers
@jonringer

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.43, NixOS, 22.05 (Quokka), 22.05.714.e5556c75ac0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"home-manager-22.05.tar.gz, nixos-22.05, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/181904
