From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgbackup: 1.1.11 -> 1.1.13
Date: Mon, 08 Jun 2020 08:48:11 +0000
Message-ID: <89680.c640462845@nixpkgs.nixlore.dev>
In-Reply-To: <89680@nixpkgs.nixlore.dev>
References: <89680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89680#issuecomment-640462845
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why don't we fetch the source instead of the release tarball and cythonize ourselves?

I'm not sure what this will solve? We usually fetch from PyPI if there's a usable sdist.
