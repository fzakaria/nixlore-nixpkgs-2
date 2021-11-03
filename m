From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `c3d` will fail the build with gcc-11: ITK-4.13/vcl_compiler.h:123:4: error: #error "Dunno about this gcc"
Date: Wed, 03 Nov 2021 20:30:25 +0000
Message-ID: <143963.c959977600@nixpkgs.nixlore.dev>
In-Reply-To: <143963@nixpkgs.nixlore.dev>
References: <143963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143963#issuecomment-959977600
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Incidentally, this will be resolved for `c3d` by #144272 (although other `itk4`-related compilation issues could occur until it's removed).
