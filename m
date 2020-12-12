From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.sonnet: Switch from hunspell to aspell
Date: Sat, 12 Dec 2020 22:39:02 +0000
Message-ID: <105965.c743915188@nixpkgs.nixlore.dev>
In-Reply-To: <105965@nixpkgs.nixlore.dev>
References: <105965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105965#issuecomment-743915188
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for having a look at this! Sorry I haven't had a chance to review it yet. I'm afraid this will need to go into the `staging` branch because so many packages depend on `sonnet`. There is a Qt update that was just merged, and a Plasma update that is about to be merged into the same branch, but I will review this as soon as that is done.
