From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] stdenv: begin work on 256b bootstrap i.e. Trusting Trust
Date: Mon, 24 Apr 2023 09:08:02 +0000
Message-ID: <227914.rc1174997179@nixpkgs.nixlore.dev>
In-Reply-To: <227914.patch.d0594d2f4230@nixpkgs.nixlore.dev>
References: <227914@nixpkgs.nixlore.dev> <227914.patch.d0594d2f4230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227914#discussion_r1174997179
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/trusting-trust/stage0-posix/mescc-tools/build.kaem b/pkgs/os-specific/linux/trusting-trust/stage0-posix/mescc-tools/build.kaem
> @@ -0,0 +1,184 @@
> +# This is a modified version of stage0-posix/x86/mescc-tools-full-kaem.kaem
> +# https://github.com/oriansj/stage0-posix-x86/blob/56e6b8df3e95f4bc04f8b420a4cd8c82c70b9efa/mescc-tools-full-kaem.kaem

The original version has copyright headers and license information.  If we want to distribute a work based on it, we have to keep those, or we're violating the license.  If you've copied any other files, please make sure those licenses are being followed as well.
