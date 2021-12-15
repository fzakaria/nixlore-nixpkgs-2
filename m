From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscodium: 1.63.0 -> 1.63.1
Date: Wed, 15 Dec 2021 04:31:15 +0000
Message-ID: <150796.c994282960@nixpkgs.nixlore.dev>
In-Reply-To: <150796@nixpkgs.nixlore.dev>
References: <150796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150796#issuecomment-994282960
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This launches for me on x86_64-linux, LGTM.

https://github.com/NixOS/nixpkgs/runs/4529710226 I guess this is not the first time I saw a timeout on the wayland test of aarch64-linux?

And... just a super newbie question, this the following expected?

![](https://user-images.githubusercontent.com/20080233/146123308-c8116893-c2f4-4d73-a5dd-81262ed256b4.jpg)

https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.vscodium.wayland.aarch64-linux
