From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] go-modules/packages: Run unit tests under subdirs
Date: Tue, 28 Jun 2022 05:49:42 +0000
Message-ID: <173702.c1168255636@nixpkgs.nixlore.dev>
In-Reply-To: <173702@nixpkgs.nixlore.dev>
References: <173702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173702#issuecomment-1168255636
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could not test all packages because of broken dependencies, but these go ones here failed (also maybe not because of the change).

@ofborg build reproxy
@ofborg build s5cmd
@ofborg build shopify-themekit
@ofborg build toxiproxy
@ofborg build victoriametrics
