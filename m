From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mailnag: enable to configure plugins
Date: Sat, 15 Aug 2020 08:23:30 +0000
Message-ID: <94202.c674367859@nixpkgs.nixlore.dev>
In-Reply-To: <94202@nixpkgs.nixlore.dev>
References: <94202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94202#issuecomment-674367859
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer I haven't to implement exactly the `mailnag.withPlugins(ps: with ps; [ goa ] )`, but now it's closer, and there's even an example in `all-packages.nix`.
