From: "alejandrosame" <alejandrosame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.sphinx-sitemap: init at 2.5.1
Date: Wed, 18 Oct 2023 11:51:20 +0000
Message-ID: <260274.c1768284969@nixpkgs.nixlore.dev>
In-Reply-To: <260274@nixpkgs.nixlore.dev>
References: <260274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260274#issuecomment-1768284969
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt I ended up disabling tests because they don't work with Sphinx v5. They could be introduced when (if) Sphinx gets bumped to v7.
