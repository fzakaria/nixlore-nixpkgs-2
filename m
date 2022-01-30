From: "mredaelli" <mredaelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] carapace: init at 0.8.5
Date: Sun, 30 Jan 2022 16:50:11 +0000
Message-ID: <156917.c1025183218@nixpkgs.nixlore.dev>
In-Reply-To: <156917@nixpkgs.nixlore.dev>
References: <156917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156917#issuecomment-1025183218
X-GitHub-Login: mredaelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @mredaelli removed the git dependency mentioned by @tomberek.

Thanks. I changed the version.

> Also, not sure how nix builds this but only the binary under cmd/carapace is relevant. The rest are just some crude utility tools.

Ha!

I thought all those binaries were actually called by the main `carapace`. Thanks!
