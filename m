From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adding a step in the installation documentation for Legacy Boot.
Date: Tue, 13 Apr 2021 17:30:27 +0000
Message-ID: <119234.c818915151@nixpkgs.nixlore.dev>
In-Reply-To: <119234@nixpkgs.nixlore.dev>
References: <119234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119234#issuecomment-818915151
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I didn't mean to disparage your efforts!

What I wanted is to figure out what made it that it was required, as we are basically testing the same instructions as part of our CI, as often as it can, and it doesn't seem to require it.

So this is odd.

Can you share your configuration file? Mainly `hardware-configuration.nix` and the `boot.loader` configuration values.
