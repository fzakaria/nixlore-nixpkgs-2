From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.wxPython_4_0: remove unused dependencies
Date: Tue, 22 Jun 2021 00:34:17 +0000
Message-ID: <94108.c865435724@nixpkgs.nixlore.dev>
In-Reply-To: <94108@nixpkgs.nixlore.dev>
References: <94108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94108#issuecomment-865435724
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those packages were the ones I was talking about here: https://github.com/NixOS/nixpkgs/pull/94108#issuecomment-670059622. I initially added them, then removed them from `propagatedBuildInputs` but forgot to remove them from the argument set.
