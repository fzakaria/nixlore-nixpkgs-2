From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] syncthing: fix eval + 1.8.0 -> 1.9.0
Date: Sat, 20 Feb 2021 23:40:07 +0000
Message-ID: <113809.c782766142@nixpkgs.nixlore.dev>
In-Reply-To: <113809@nixpkgs.nixlore.dev>
References: <113809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113809#issuecomment-782766142
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Not sure if we want to backport all these releases or just 1.9.0, tbh.

For the stable channel, the most conservative change seem to be appropriate, like just updating to the next release (1.9 in this case).
