From: "arcuru" <arcuru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mullvad-vpn: add mullvad-exclude wrapper & systemPackage
Date: Mon, 07 Nov 2022 18:03:37 +0000
Message-ID: <179695.c1305989385@nixpkgs.nixlore.dev>
In-Reply-To: <179695@nixpkgs.nixlore.dev>
References: <179695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179695#issuecomment-1305989385
X-GitHub-Login: arcuru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ymarkus Do you want to finish this? It just needs a couple of minor tweaks. If you're not interested or don't respond by next week I'll create a PR that supersedes this one with the necessary changes so we can get it in before the 22.11 branch off.

I've tested these changes and can confirm that they work appropriately. My alternate commit can be pulled if anyone wants to use it for testing: https://github.com/patricksjackson/nixpkgs/commit/dcd08ea2ba5acaf0550c63846a1b878b13974d61
