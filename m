From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gramps: 5.1.4 -> 5.1.6
Date: Sun, 14 Jan 2024 00:32:07 +0000
Message-ID: <250953.c1890806899@nixpkgs.nixlore.dev>
In-Reply-To: <250953@nixpkgs.nixlore.dev>
References: <250953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250953#issuecomment-1890806899
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you allowing the use of "python-2.7.18.7"?

Since this expression is called with `pythonPackages = python3Packages`, looks like there is no problem.
