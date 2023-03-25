From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/customisation: callPackageWith should abort with errors
Date: Sat, 25 Mar 2023 16:16:35 +0000
Message-ID: <222963.c1483860960@nixpkgs.nixlore.dev>
In-Reply-To: <222963@nixpkgs.nixlore.dev>
References: <222963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222963#issuecomment-1483860960
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This just broke `signalbackup-tool` on `x86_64-darwin`. Why have CI if folks don’t pay attention to it? (Sorry for being grumpy, this has happened to me a few time recently on packages I maintain.)
