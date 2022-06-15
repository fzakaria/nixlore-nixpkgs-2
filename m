From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nfs: clean-up and RFC42 compliance
Date: Wed, 15 Jun 2022 06:55:54 +0000
Message-ID: <177601.c1156061300@nixpkgs.nixlore.dev>
In-Reply-To: <177601@nixpkgs.nixlore.dev>
References: <177601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177601#issuecomment-1156061300
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if we have any resident NFS experts around here - but before merging this, I would very much like if someone could comment on the 2nd commit that disables the locking tests for NFSv3.
