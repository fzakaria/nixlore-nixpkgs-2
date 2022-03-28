From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: 2.34-115 -> 2.35-30
Date: Mon, 28 Mar 2022 07:20:06 +0000
Message-ID: <165979.c1080287740@nixpkgs.nixlore.dev>
In-Reply-To: <165979@nixpkgs.nixlore.dev>
References: <165979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165979#issuecomment-1080287740
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They even say the flag was removed:
> * The --enable-static-pie option is no longer available.  The glibc build
  configuration script now automatically detects static-pie support in the
  toolchain and architecture and enables it if available.
