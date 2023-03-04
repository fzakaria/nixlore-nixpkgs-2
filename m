From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf: Install shell completion files
Date: Sat, 04 Mar 2023 17:55:16 +0000
Message-ID: <219533.c1454821625@nixpkgs.nixlore.dev>
In-Reply-To: <219533@nixpkgs.nixlore.dev>
References: <219533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219533#issuecomment-1454821625
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I notice that my change makes the `fzf` nixos module's option `fuzzyCompletion` a bit redundant? Is there any reason for anyone to install `fzf` yet not enable shell completion?

cc @laalsaas.
