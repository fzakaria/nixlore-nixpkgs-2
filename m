From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The ghostscript build is broken on release-20.09
Date: Thu, 22 Oct 2020 09:45:33 +0000
Message-ID: <101337.c714372101@nixpkgs.nixlore.dev>
In-Reply-To: <101337@nixpkgs.nixlore.dev>
References: <101337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101337#issuecomment-714372101
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My backport of https://github.com/NixOS/nixpkgs/pull/101199 was at fault, I reverted it [here](https://github.com/NixOS/nixpkgs/pull/101199#issuecomment-714370999).
