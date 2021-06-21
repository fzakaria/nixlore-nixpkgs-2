From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openmpi: build fails on aarch64-darwin
Date: Mon, 21 Jun 2021 16:32:55 +0000
Message-ID: <127608.c865179447@nixpkgs.nixlore.dev>
In-Reply-To: <127608@nixpkgs.nixlore.dev>
References: <127608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127608#issuecomment-865179447
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Submitted PR https://github.com/NixOS/nixpkgs/pull/127694 which disables Fortran support for OpenMPI on aarch64-darwin. Would that fix the issue for you or do you require Fortran?
