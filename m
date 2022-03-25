From: "janfrode" <janfrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `perlPackages.XMLLibXSLT` fails on M1 Mac
Date: Fri, 25 Mar 2022 08:42:56 +0000
Message-ID: <162390.c1078786809@nixpkgs.nixlore.dev>
In-Reply-To: <162390@nixpkgs.nixlore.dev>
References: <162390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162390#issuecomment-1078786809
X-GitHub-Login: janfrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like a trivial failure (can't find -lz), but unfortunately I have no idea how to fix nix builds..
