From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Channel blocker: aarch64 nixos-sd-image
Date: Sun, 14 Jun 2020 07:17:27 +0000
Message-ID: <90285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90285
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Output limit exceeded
https://hydra.nixos.org/build/122144214

```
Checking for unused clusters.
firmware_part.img: 20 files, 12115/15321 clusters
61440+0 records in
61440+0 records out
31457280 bytes (31 MB, 30 MiB) copied, 3.43497 s, 9.2 MB/s
/nix/store/v243glwi4vp4cx7jb12jrwgflnbkd5cn-nixos-sd-image-20.09pre229527.6ce032f79b2-aarch64-linux.img/sd-image/nixos-sd-image-20.09pre229527.6ce032f79b2-aarch64-linux.img : 23.69%   (2790121472 => 661003449 bytes, /nix/store/v243glwi4vp4cx7jb12jrwgflnbkd5cn-nixos-sd-image-20.09pre229527.6ce032f79b2-aarch64-linux.img/sd-image/nixos-sd-image-20.09pre229527.6ce032f79b2-aarch64-linux.img.zst) 
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90285
