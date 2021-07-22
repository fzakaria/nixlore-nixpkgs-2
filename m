From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openrazer: Change plugdev group to openrazer
Date: Thu, 22 Jul 2021 14:31:04 +0000
Message-ID: <130625.c884960318@nixpkgs.nixlore.dev>
In-Reply-To: <130625@nixpkgs.nixlore.dev>
References: <130625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130625#issuecomment-884960318
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why this targets staging, it does not need to. Generally we target staging when there are >500 rebuilds.

Please rebase on master.
