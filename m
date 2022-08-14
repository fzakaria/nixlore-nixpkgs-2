From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dodo: init at 2022-08-13
Date: Sun, 14 Aug 2022 09:30:04 +0000
Message-ID: <186415.c1214320295@nixpkgs.nixlore.dev>
In-Reply-To: <186415@nixpkgs.nixlore.dev>
References: <186415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186415#issuecomment-1214320295
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still think that notmuch should be included because it is essential for the program to work and it would be expected that we ship a program with all required components included, so that it could be run via nix run nixpkgs#dodo without hiccups. A user may override the package if he chooses to use a custom build of notmuch

Yes, I think that is reasonable! :+1:
