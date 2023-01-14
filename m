From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enforce consistent formatting in maintainer list
Date: Sat, 14 Jan 2023 23:49:46 +0000
Message-ID: <210786.c1382966460@nixpkgs.nixlore.dev>
In-Reply-To: <210786@nixpkgs.nixlore.dev>
References: <210786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210786#issuecomment-1382966460
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe the use of https://github.com/nix-community/rnix-parser is worth investigating? It works on the ast level and do preserve comments when parsing.
