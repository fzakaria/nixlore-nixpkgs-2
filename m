From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add a bunch of riscv-related packages
Date: Sun, 29 Jan 2023 00:17:52 +0000
Message-ID: <213222.c1407518991@nixpkgs.nixlore.dev>
In-Reply-To: <213222@nixpkgs.nixlore.dev>
References: <213222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213222#issuecomment-1407518991
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

May I ask why so many just want riscv-gnu-toolchain instead of using `pkgsCross.riscv64.stdenv.cc`, is there any specific feature that is not available in the nixpkgs toolchain?
