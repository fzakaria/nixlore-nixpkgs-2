From: "wirew0rm" <wirew0rm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picoscope: 7.0.100 -> 7.1.11
Date: Mon, 30 Oct 2023 11:44:13 +0000
Message-ID: <255311.c1785013859@nixpkgs.nixlore.dev>
In-Reply-To: <255311@nixpkgs.nixlore.dev>
References: <255311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255311#issuecomment-1785013859
X-GitHub-Login: wirew0rm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<strike>Unfortunately this is again outdated and these sources have not been updated again upstream so this will not build.</strike>
EDIT: I compared with the non rc versions I switched to when debugging my local problems, seems this still builds...

I've been trying to test  this for a while while now and I keep getting all my picoscopes shown as "Unsupported Device" on all of my nix systems... I first thought this was a local configuration problem but i could reproduce on my other machines, so I wanted to ask here if anyone else has the same problems. Also posted on the official support forum: https://www.picotech.com/support/viewtopic.php?t=42556 but since it might be nixpkgs related I'm trying to get some more attention here, too.

If I get my scopes working again I'll add my test results to for the PR to maybe get this merged.
