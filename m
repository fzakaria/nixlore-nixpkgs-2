From: "dev-null-undefined" <dev-null-undefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/i3lock: i3lock program with u2fSupport option
Date: Sat, 26 Aug 2023 17:03:16 +0000
Message-ID: <205578.c1694411031@nixpkgs.nixlore.dev>
In-Reply-To: <205578@nixpkgs.nixlore.dev>
References: <205578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205578#issuecomment-1694411031
X-GitHub-Login: dev-null-undefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, how can this be used with betterlockscreen?

From quickly checking on my phone it probably will not work.
But the fix should be quiet simply just creating link named i3lock just like the second commit of this PR did.

Note: I am not familiar with betterlockscreen I am making the assumption that it is just some sort of i3lock wrapper.
