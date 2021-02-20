From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libglvnd: disable asm on aarch64-darwin
Date: Sat, 20 Feb 2021 05:02:18 +0000
Message-ID: <113751.c782561220@nixpkgs.nixlore.dev>
In-Reply-To: <113751@nixpkgs.nixlore.dev>
References: <113751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113751#issuecomment-782561220
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apple Silicon support is not in yet, but there are a few fixes like this that unlock many packages and keep #105026 lean.

I think it's ok to merge them into master ahead of time.
