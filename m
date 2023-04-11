From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [22.11] wireshark: 4.0.3 -> 4.0.4
Date: Tue, 11 Apr 2023 17:47:04 +0000
Message-ID: <225446.r1379798886@nixpkgs.nixlore.dev>
In-Reply-To: <225446@nixpkgs.nixlore.dev>
References: <225446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225446#pullrequestreview-1379798886
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I did some functional tests, everything looks good.

Result of `nixpkgs-review pr 225446` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  19 packages built:

- compactor
- credslayer
- credslayer.dist
- dbmonster
- haka
- hfinger
- hfinger.dist
- ostinato
- python310Packages.pyshark
- python310Packages.pyshark.dist
- python39Packages.pyshark
- python39Packages.pyshark.dist
- termshark
- tshark (wireshark-cli)
- tshark.dev (wireshark-cli.dev)
- wifite2
- wifite2.dist
- wireshark (wireshark-qt)
- wireshark.dev (wireshark-qt.dev)

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
