From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [WIP] Peertube package (opening for collaboration+help)
Date: Fri, 10 Sep 2021 10:10:27 +0000
Message-ID: <137220.c916790885@nixpkgs.nixlore.dev>
In-Reply-To: <137220@nixpkgs.nixlore.dev>
References: <137220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137220#issuecomment-916790885
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just a thought, but if we could upstream the changes that were needed to make the package.json file work, then we wouldn't need to commit those lockfiles, just the yarn.nix.
> Could we try to open an issue upstream with the problems in their package.json ?
> (happy to do it myself if you tell me how the package.json files have been modified)

They're actually unmodified. I don't fully understand how yarn2nix works and other examples used all three files. But maybe then this would work without them.
