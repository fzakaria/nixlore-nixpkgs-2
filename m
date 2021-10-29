From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/agate: init
Date: Fri, 29 Oct 2021 10:04:22 +0000
Message-ID: <141650.c954616376@nixpkgs.nixlore.dev>
In-Reply-To: <141650@nixpkgs.nixlore.dev>
References: <141650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141650#issuecomment-954616376
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer as per our emails 8 months ago :sweat_smile: any thoughts on this module?

Slightly not sure about the certificates dir and the preStart making the directories.


I've opted to not have an ez firewall setting since you can just change the addresses (and as a result ports) easily. I can put some docs on the agate gh and maybe nixos wiki for how to set your own open ports
