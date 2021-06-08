From: "mdevlamynck" <mdevlamynck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all Jetbrains products: update to latest version
Date: Tue, 08 Jun 2021 07:39:55 +0000
Message-ID: <126014.c856535811@nixpkgs.nixlore.dev>
In-Reply-To: <126014@nixpkgs.nixlore.dev>
References: <126014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126014#issuecomment-856535811
X-GitHub-Login: mdevlamynck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on x86_64-linux
- [x] executables tested on x86_64-linux
- [x] all depending packages build

##### Comments

It seems the failing aarch64-linux packages were already failing prior to this PR.
