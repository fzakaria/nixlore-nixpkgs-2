From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: aarch64-linux: gcc9 -> gcc12
Date: Sun, 26 Feb 2023 21:09:44 +0000
Message-ID: <207135.c1445468353@nixpkgs.nixlore.dev>
In-Reply-To: <207135@nixpkgs.nixlore.dev>
References: <207135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207135#issuecomment-1445468353
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > If you tell me where you want them, I can re-upload to the correct place.
> 
> The commit would be `21ec906463ea8f11abf3f9091ddd4c3276516e58`, with the same files. Sorry about that!

```
❯ aws s3 ls --recursive s3://nixpkgs-tarballs/stdenv-linux/aarch64/21ec906463ea8f11abf3f9091ddd4c3276516e58/
2023-02-26 15:57:34   20461272 stdenv-linux/aarch64/21ec906463ea8f11abf3f9091ddd4c3276516e58/bootstrap-tools.tar.xz
2023-02-26 15:57:34     257384 stdenv-linux/aarch64/21ec906463ea8f11abf3f9091ddd4c3276516e58/busybox
```

Hopefully, I got it right now, heading to sleep.
