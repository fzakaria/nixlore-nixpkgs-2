From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc48: remove
Date: Wed, 20 Sep 2023 17:38:20 +0000
Message-ID: <256328.c1728173042@nixpkgs.nixlore.dev>
In-Reply-To: <256328@nixpkgs.nixlore.dev>
References: <256328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256328#issuecomment-1728173042
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not being referenced doesn't seem like very relevant argument to me, as compilers in particular tend to be often used from outside (by `nix-shell` or others).  I personally think these might be old enough to drop, but perhaps someone will bring a good enough use case for them.
