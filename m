From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-gitignore: filter-out .git
Date: Thu, 12 Nov 2020 19:17:40 +0000
Message-ID: <94960.c726284626@nixpkgs.nixlore.dev>
In-Reply-To: <94960@nixpkgs.nixlore.dev>
References: <94960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94960#issuecomment-726284626
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How did you test it?

See the reproduction steps of the linked issue

> I assume you know, but the nix-gitignore in siers/nix-gitignore has the
`.git` pattern added and it seems to be working judging by no issues filed
about this.

No, I did not know siers/nix-gitignore existed before opening this PR. Anyway I'd like to keep using the one in nixpkgs.
