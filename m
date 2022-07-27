From: "OlivierNicole" <OlivierNicole@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwg-panel: 0.5.7 -> 0.6.1
Date: Wed, 27 Jul 2022 13:19:47 +0000
Message-ID: <159600.c1196754150@nixpkgs.nixlore.dev>
In-Reply-To: <159600@nixpkgs.nixlore.dev>
References: <159600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159600#issuecomment-1196754150
X-GitHub-Login: OlivierNicole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was going to submit a PR to jump directly to 0.7.2 before seeing this one. I confirm that adding a few missing run-time Python dependencies makes the tray module work. See https://github.com/OlivierNicole/nixpkgs/commit/d79b21d2df06333710f9ade111f9c4c60850bd2e  for a working patch.
