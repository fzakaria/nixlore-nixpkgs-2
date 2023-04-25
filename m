From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.platforms.loongarch64: init
Date: Tue, 25 Apr 2023 03:02:42 +0000
Message-ID: <227560.c1521093626@nixpkgs.nixlore.dev>
In-Reply-To: <227560@nixpkgs.nixlore.dev>
References: <227560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227560#issuecomment-1521093626
X-GitHub-Login: jackyliu16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~The platform seems facing a situation that it hasn't been supported by newlib and the glibc under the version 2.36[1](https://mail.gnu.org/archive/html/info-gnu/2022-08/msg00000.html), thus maybe it's need to update the version of `glibc`~~
my nixpkgs version issue, it seems the latest version of glibc is 2.37
