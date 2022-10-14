From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nautilus Audio/Video Properties: Your GStreamer installation is missing a plug-in.
Date: Fri, 14 Oct 2022 08:25:37 +0000
Message-ID: <195936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195936
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When attempting to view audio or video properties in GNOME Files (nautilus), it shows nothing but the error message "Your GStreamer installation is missing a plug-in".

### Steps To Reproduce
Steps to reproduce the behavior:
1. Launch GNOME Files
2. Right-click on an audio or video file and go to its "Properties"
3. Go to "Audio/Video Properties"

### Expected behavior
It should show Audio/Video Properties without errors.

### Screenshots
![图片](https://user-images.githubusercontent.com/12882091/195799001-420c2722-6df4-4e7d-ae49-00106e94a3f0.png)

### Additional context
Image Properties works as expected.

### Notify maintainers

@NixOS/gnome

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.72, NixOS, 22.11 (Raccoon), 22.11pre417295.ba187fbdc5e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(yes): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/195936
