From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] verilog: cleanup & test
Date: Mon, 14 Sep 2020 20:06:11 +0000
Message-ID: <97613.c692284522@nixpkgs.nixlore.dev>
In-Reply-To: <97613@nixpkgs.nixlore.dev>
References: <97613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97613#issuecomment-692284522
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could try asking for access to https://github.com/nix-community/aarch64-build-box (instructions in the README) -- unfortunately, ofborg deployment has been broken for a while, ~and we need Graham to fix it (who is unavailable on account of having a newborn to help take care of)~. It's been fixed, but to get three evaluators back, we need to deploy down to 1 evaluator, and then back up, which I don't currently have the time to do.
