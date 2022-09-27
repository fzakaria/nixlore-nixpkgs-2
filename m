From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Add systemverilog plugin to yosys
Date: Tue, 27 Sep 2022 21:52:57 +0000
Message-ID: <173225.c1260092929@nixpkgs.nixlore.dev>
In-Reply-To: <173225@nixpkgs.nixlore.dev>
References: <173225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173225#issuecomment-1260092929
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ofbuild fail report in https://logs.nix.ci/?key=nixos/nixpkgs.173225&attempt_id=5843089f-29c4-402c-9b2a-ea671596842a looks like it is the one that I observed can be fixed with the patch suggested in [the comment above](https://github.com/NixOS/nixpkgs/pull/173225#issuecomment-1259098627)

Investigating other ofborg issues now as it looks like they work fine on my machine.
