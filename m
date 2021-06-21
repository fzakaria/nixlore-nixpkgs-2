From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpi: make fortran support optional, disable fortran on aarch64-darwin
Date: Mon, 21 Jun 2021 16:56:05 +0000
Message-ID: <127694.c865193577@nixpkgs.nixlore.dev>
In-Reply-To: <127694@nixpkgs.nixlore.dev>
References: <127694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127694#issuecomment-865193577
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am in principle not against making the Fortran support optional. Is there no option to rather fix gortran on aarch64-darwin? That would be a more natural first step. Lot's of packages need will need the Fortran support.
