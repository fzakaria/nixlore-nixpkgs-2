From: "priegger" <priegger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nix-channel: only try to remove the nix-channel binary if it exists
Date: Tue, 08 Aug 2023 07:31:48 +0000
Message-ID: <245038.c1669067976@nixpkgs.nixlore.dev>
In-Reply-To: <245038@nixpkgs.nixlore.dev>
References: <245038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245038#issuecomment-1669067976
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth : Since #242098 was backported to 23.05, this one should be backported, too, I think.

Can this be done automatically or should I create a backport pr manually?
