From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.Starman: enable IPv6
Date: Fri, 29 Sep 2023 13:31:11 +0000
Message-ID: <257722.c1740902702@nixpkgs.nixlore.dev>
In-Reply-To: <257722@nixpkgs.nixlore.dev>
References: <257722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257722#issuecomment-1740902702
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for merging! I wonder if it should be mentioned in the Release notes, changing the behaviour of nix-serve from listening v4-only to listening on v4+v6 (linux).
