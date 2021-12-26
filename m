From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: disable debug info on aarch64-linux
Date: Sun, 26 Dec 2021 11:48:47 +0000
Message-ID: <152218.c1001164074@nixpkgs.nixlore.dev>
In-Reply-To: <152218@nixpkgs.nixlore.dev>
References: <152218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152218#issuecomment-1001164074
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sizes now:
```
/nix/store/7hf3iiw993iwd395s21bzkwjxal5ljjj-qemu-6.1.0           1122784736
/nix/store/wbfy9shaxfhin5iy1ml18vq9br61xsg3-qemu-6.1.0-ga            776752
```

I also built `nixos.amazonImage.aarch64-linux`.
