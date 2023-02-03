From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mongodb: fixes build and sanitize package
Date: Fri, 03 Feb 2023 12:12:46 +0000
Message-ID: <172009.c1415790413@nixpkgs.nixlore.dev>
In-Reply-To: <172009@nixpkgs.nixlore.dev>
References: <172009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172009#issuecomment-1415790413
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can this be closed?

I think we can, AFAIK we have both old and new versions working and mongodb 6 as default pkg.

What will be missing is to deprecate old versions (https://github.com/NixOS/nixpkgs/issues/195448) but honestly I am without energy to pursue this.

Thanks for the help everyone, if anyone need a bit of this PR, feel free to grab.
