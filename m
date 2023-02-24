From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/stdenv/linux: bootstrap-files for third (and final) mips ABI: n32
Date: Fri, 24 Feb 2023 15:33:49 +0000
Message-ID: <188334.c1443858740@nixpkgs.nixlore.dev>
In-Reply-To: <188334@nixpkgs.nixlore.dev>
References: <188334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188334#issuecomment-1443858740
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally recovered my identities to upload this!

One question, you have this going in:

```
nixpkgs-tarballs/stdenv-linux/mips64el/97d9c84e1df4397b43ecb39359f1bd003cd44585
```

But shouldn't it go in `mips64el-n32`?
