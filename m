From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python: enable opt-in parallel build_ext builds for setuptools
Date: Mon, 25 Apr 2022 23:28:08 +0000
Message-ID: <169761.c1109136554@nixpkgs.nixlore.dev>
In-Reply-To: <169761@nixpkgs.nixlore.dev>
References: <169761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169761#issuecomment-1109136554
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not specifically, but anything with setuptools based C extensions is probably eligible. I suspect that trying this on a few cython based packages will yield useful results.
