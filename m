From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] systemd: 253.5 -> 254.3
Date: Wed, 19 Jul 2023 19:56:06 +0000
Message-ID: <243242.r1537927253@nixpkgs.nixlore.dev>
In-Reply-To: <243242@nixpkgs.nixlore.dev>
References: <243242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243242#pullrequestreview-1537927253
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please reflow the patches with the process described right above the `patches =` line:

https://github.com/NixOS/nixpkgs/pull/243242/files#diff-a284772b505bd573f834b58591d380128545257d9e02601dbe112548526c8710R170-R174

This does also take care of some tiny details like not adding the git version pointers to the patches.
