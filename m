From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numpy: fix distutils patch for 1.19.0
Date: Sat, 11 Jul 2020 17:15:54 +0000
Message-ID: <92112.c657097753@nixpkgs.nixlore.dev>
In-Reply-To: <92112@nixpkgs.nixlore.dev>
References: <92112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92112#issuecomment-657097753
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any plans for `python2Packages.numpy`?  The problem is that there the version is overridden to 1.16.5 and the updated patch [won't apply](https://hydra.nixos.org/build/123643055)...
