From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services/kmscon: fix systemd configuration
Date: Sun, 21 Feb 2021 13:43:12 +0000
Message-ID: <113237.c782860348@nixpkgs.nixlore.dev>
In-Reply-To: <113237@nixpkgs.nixlore.dev>
References: <113237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113237#issuecomment-782860348
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reproduced the issue on a nixos-rebuild build-vm vm without the PR and checked it is fixed with it.
