From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.packages.ghc96: bump memory and parallel
Date: Mon, 27 Mar 2023 13:45:45 +0000
Message-ID: <223284.c1485126699@nixpkgs.nixlore.dev>
In-Reply-To: <223284@nixpkgs.nixlore.dev>
References: <223284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223284#issuecomment-1485126699
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if we should avoid pull request patch because the content might change if the PR is updated. Should I pick the commit from the source branch instead?

Yeah, always try to sanitize the commit path by removing the pull request from the path.
