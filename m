From: "VergeDX" <VergeDX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: add support for Apple M1
Date: Thu, 24 Mar 2022 07:30:01 +0000
Message-ID: <160115.c1077319312@nixpkgs.nixlore.dev>
In-Reply-To: <160115@nixpkgs.nixlore.dev>
References: <160115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160115#issuecomment-1077319312
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Original Perl code snippet here, that was really hard to understand:

https://github.com/NixOS/nixpkgs/blob/14260bb7ba68fd8c7cc088b71d9ae947bdba4c10/pkgs/applications/editors/jetbrains/update.pl#L71-L76

And use here cast sha256 hash to base32 nix hash:

https://github.com/NixOS/nixpkgs/blob/14260bb7ba68fd8c7cc088b71d9ae947bdba4c10/pkgs/applications/editors/jetbrains/update.pl#L84
