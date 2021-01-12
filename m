From: "holymonson" <holymonson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: propose exporting headers to $out/usr/include
Date: Tue, 12 Jan 2021 12:31:10 +0000
Message-ID: <109078.c758625457@nixpkgs.nixlore.dev>
In-Reply-To: <109078@nixpkgs.nixlore.dev>
References: <109078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109078#issuecomment-758625457
X-GitHub-Login: holymonson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, `-sysroot` or `--sysroot` is also available in gcc, though it's mainly used by clang. https://gcc.gnu.org/onlinedocs/gcc/Directory-Options.html
