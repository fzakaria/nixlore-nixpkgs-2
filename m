From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nmap: 7.80 -> 7.91
Date: Wed, 28 Jul 2021 19:50:03 +0000
Message-ID: <131861.c888576591@nixpkgs.nixlore.dev>
In-Reply-To: <131861@nixpkgs.nixlore.dev>
References: <131861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131861#issuecomment-888576591
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI `nmap-unfree` is at 7.91 because of some licensing stuff. Not sure about the current state though. If we want to update `pkgs.nmap` we should get rid of the `nmap-unfree` expression IMHO.

EDIT: full-service link: https://github.com/NixOS/nixpkgs/pull/113381
