From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/power-management: use systemd-sleep features instead of units
Date: Wed, 22 Mar 2023 21:28:14 +0000
Message-ID: <200874.c1480284632@nixpkgs.nixlore.dev>
In-Reply-To: <200874@nixpkgs.nixlore.dev>
References: <200874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200874#issuecomment-1480284632
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's still marked as draft (because it's missing release notes) ;)
> 
> I locally rebased this on top of current staging-next to test it with systemd 253, but I'm also unsure how to test this - we have zero "suspend-and-resume" VM tests.

Time to introduce a suspend and resume VM test then :>>>
