From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/prometheus: Fix match groups
Date: Mon, 28 Jun 2021 05:12:06 +0000
Message-ID: <127889.c869361199@nixpkgs.nixlore.dev>
In-Reply-To: <127889@nixpkgs.nixlore.dev>
References: <127889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127889#issuecomment-869361199
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the comments. Yes, if it's the case that upstream has proper support for decoupling secrets from the config now, I'm inclined to revert instead. I'll open a PR when I have time later if no one beats me to it.
