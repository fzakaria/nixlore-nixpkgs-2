From: "bluca" <bluca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: suggest using `--runtime` on `systemctl edit`
Date: Wed, 27 Sep 2023 14:56:58 +0000
Message-ID: <252766.c1737571900@nixpkgs.nixlore.dev>
In-Reply-To: <252766@nixpkgs.nixlore.dev>
References: <252766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252766#issuecomment-1737571900
X-GitHub-Login: bluca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A generic "tried to write but filesystem read-only, try again with --runtime" would make sense to me, as it's not nix-specific
