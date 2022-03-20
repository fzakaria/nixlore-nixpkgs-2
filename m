From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squashfsTools: 4.5 -> 4.5.1
Date: Sun, 20 Mar 2022 01:16:30 +0000
Message-ID: <164847.c1073142317@nixpkgs.nixlore.dev>
In-Reply-To: <164847@nixpkgs.nixlore.dev>
References: <164847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164847#issuecomment-1073142317
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15:

```
applying patch /nix/store/w23yliyrq2mg5sqh79rcwhxhnvk01frw-darwin.patch
patching file squashfs-tools/action.c
Hunk #2 succeeded at 2419 (offset 1 line).
patching file squashfs-tools/info.c
patching file squashfs-tools/mksquashfs.c
Hunk #3 succeeded at 5084 (offset 54 lines).
Hunk #4 succeeded at 5823 (offset 54 lines).
Hunk #5 succeeded at 5864 (offset 54 lines).
patching file squashfs-tools/read_xattrs.c
Hunk #1 FAILED at 31.
1 out of 1 hunk FAILED -- saving rejects to file squashfs-tools/read_xattrs.c.rej
```
