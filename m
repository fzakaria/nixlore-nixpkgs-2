From: "regadas" <regadas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scala-cli: add aarch64-darwin to sources
Date: Fri, 29 Jul 2022 07:28:05 +0000
Message-ID: <178711.c1198965811@nixpkgs.nixlore.dev>
In-Reply-To: <178711@nixpkgs.nixlore.dev>
References: <178711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178711#issuecomment-1198965811
X-GitHub-Login: regadas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, y'all. Looking back and knowing more about Nix now, I also feel this should not be the way to go. All pkgs should follow the same strategy otherwise, it's the source of confusion.

I went ahead and created https://github.com/NixOS/nixpkgs/pull/183601 please take a look.

@kubukoz sorry I missed your reply 🙏
