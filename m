From: "gabysbrain" <gabysbrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [restic] Allow backup without prune/check
Date: Mon, 19 Jun 2023 21:29:43 +0000
Message-ID: <216457.c1597786162@nixpkgs.nixlore.dev>
In-Reply-To: <216457@nixpkgs.nixlore.dev>
References: <216457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216457#issuecomment-1597786162
X-GitHub-Login: gabysbrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `pruneOpts` is empty then the prune and check aren't run
