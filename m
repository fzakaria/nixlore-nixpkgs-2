From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: install git LFS with --local
Date: Wed, 04 Aug 2021 09:30:45 +0000
Message-ID: <113580.c892510467@nixpkgs.nixlore.dev>
In-Reply-To: <113580@nixpkgs.nixlore.dev>
References: <113580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113580#issuecomment-892510467
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note: I suspect this PR could cause git-lfs files in submodules not be fetched, so it may still need minor refinement.

Oh, I see. I'll try to test it.
