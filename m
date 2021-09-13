From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-21.05] nixos/amazonImageZfs: init
Date: Mon, 13 Sep 2021 17:43:07 +0000
Message-ID: <137665.c918424946@nixpkgs.nixlore.dev>
In-Reply-To: <137665@nixpkgs.nixlore.dev>
References: <137665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137665#issuecomment-918424946
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We will need to merge #137676 first as well, assuming the backport is approved, since this PR depends on that one. I'm going to merge this PR into that one locally and test to ensure the build actually functions properly.
