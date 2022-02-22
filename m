From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: convert nixos manpages to commonmark
Date: Tue, 22 Feb 2022 14:17:15 +0000
Message-ID: <161122.c1047841912@nixpkgs.nixlore.dev>
In-Reply-To: <161122@nixpkgs.nixlore.dev>
References: <161122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161122#issuecomment-1047841912
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd rather have them in mdoc/troff format to be honest, since they are dedicated man pages anyways. Nix >= 2.4 shows how atrocious the results are when using markdown for man pages.
