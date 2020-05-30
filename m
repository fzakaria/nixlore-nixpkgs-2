From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-daemon module: do not rely on the daemon being running
Date: Sat, 30 May 2020 09:41:23 +0000
Message-ID: <89191.r421392935@nixpkgs.nixlore.dev>
In-Reply-To: <89191@nixpkgs.nixlore.dev>
References: <89191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89191#pullrequestreview-421392935
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I checked that a switch to this revision of nixpkgs which is also restarting nix-daemon works. So this really fixes #72372.

Reviewed-by: symphorien <symphorien@users.noreply.github.com>
