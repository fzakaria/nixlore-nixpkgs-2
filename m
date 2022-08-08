From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ptex: 2.4.1 -> 2.4.2
Date: Mon, 08 Aug 2022 19:59:28 +0000
Message-ID: <185348.c1208550080@nixpkgs.nixlore.dev>
In-Reply-To: <185348@nixpkgs.nixlore.dev>
References: <185348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185348#issuecomment-1208550080
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review build went successfull on NixOS 22.05 Linux x64.
The project doesn't depend on pkg-config anymore so I removed it.
Otherwise upstream changes are minor.
Able to run the program.
