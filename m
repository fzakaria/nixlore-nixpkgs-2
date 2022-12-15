From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [release-22.05] firefox*: 107.0.1 -> 108.0; firefox-esr-unwrapped: 102.5.0esr -> 102.6.0esr
Date: Thu, 15 Dec 2022 10:45:29 +0000
Message-ID: <205991.c1352877809@nixpkgs.nixlore.dev>
In-Reply-To: <205991@nixpkgs.nixlore.dev>
References: <205991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205991#issuecomment-1352877809
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The commit prefix firefox* made it not trigger unfortunately.

Yes, it didn't trigger for firefox-unwrapped, because the attribute name in the commit message isn't set correctly.
