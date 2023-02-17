From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: use sudo when whoami != root
Date: Fri, 17 Feb 2023 08:30:42 +0000
Message-ID: <216710.c1434294454@nixpkgs.nixlore.dev>
In-Reply-To: <216710@nixpkgs.nixlore.dev>
References: <216710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216710#issuecomment-1434294454
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this version is a bit better, since it focuses on just the local build case. The remote build case is more complicated to handle well.
