From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: warn about use of stdenv.glibc
Date: Tue, 10 May 2022 21:55:17 +0000
Message-ID: <172391.c1122921348@nixpkgs.nixlore.dev>
In-Reply-To: <172391@nixpkgs.nixlore.dev>
References: <172391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172391#issuecomment-1122921348
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i changed some of them to `stdenv.cc.libc` but most of the place that use this are for unfree programs
