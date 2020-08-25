From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Disable trifecta tests on AArch64, as they tend to fail and prevent the build
Date: Tue, 25 Aug 2020 12:32:55 +0000
Message-ID: <96271.c679996238@nixpkgs.nixlore.dev>
In-Reply-To: <96271@nixpkgs.nixlore.dev>
References: <96271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96271#issuecomment-679996238
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@golddranks This looks good to me.  Could you rebase this on the `haskell-updates` branch?

We generally like haskell-related stuff to go into the `haskell-updates` branch before merging into `master`.
