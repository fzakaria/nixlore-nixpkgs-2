From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang multilib test
Date: Sat, 14 Nov 2020 19:49:30 +0000
Message-ID: <103833.c727256807@nixpkgs.nixlore.dev>
In-Reply-To: <103833@nixpkgs.nixlore.dev>
References: <103833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103833#issuecomment-727256807
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removal of this file might be the issue, I don't really know what it's about but I can already see 32 bit stuff (and it's the 32 bit part of the test which fails) https://github.com/NixOS/nixpkgs/blob/d87b595e5326684ac74d4fb1192788c518345563/pkgs/development/libraries/glibc/2.27-CVE-2019-19126.patch
