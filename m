From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: deterministic .desktop file
Date: Mon, 01 Jun 2020 09:23:20 +0000
Message-ID: <89179.c636730570@nixpkgs.nixlore.dev>
In-Reply-To: <89179@nixpkgs.nixlore.dev>
References: <89179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89179#issuecomment-636730570
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the difficulty is that `home-manager` has to work on non nixos machines, and this makes it hard to integrate with nixos options.
