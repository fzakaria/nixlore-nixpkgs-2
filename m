From: "lasers" <lasers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deja-dup: add dconf
Date: Fri, 29 Jan 2021 12:29:56 +0000
Message-ID: <111123.c769777264@nixpkgs.nixlore.dev>
In-Reply-To: <111123@nixpkgs.nixlore.dev>
References: <111123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111123#issuecomment-769777264
X-GitHub-Login: lasers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before I installed dconf manually on KDE, deja-dup would try to make a backup repeatedly at random times instead of scheduled weekly because it didn't write down the new last backup date. Also, this is my first Nix contribution. Sorry if it's no-op.
