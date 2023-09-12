From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mpfi
Date: Tue, 12 Sep 2023 20:12:18 +0000
Message-ID: <254809.c1716358112@nixpkgs.nixlore.dev>
In-Reply-To: <254809@nixpkgs.nixlore.dev>
References: <254809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254809#issuecomment-1716358112
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can definitely get the old tarball from cache.nixos.org. Actually the lead author has some tarball on the homepage, I have not checked if it is the same. The tarball seems to have the missing file; tagged version contains the declaration of the missing function… 

The file has appeared in the Git history two weeks after the release tag, literally in the next commit. Which at least builds.
