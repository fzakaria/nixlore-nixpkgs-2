From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bottles: update version + bugfixes
Date: Mon, 02 Aug 2021 21:16:24 +0000
Message-ID: <132342.c891339002@nixpkgs.nixlore.dev>
In-Reply-To: <132342@nixpkgs.nixlore.dev>
References: <132342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132342#issuecomment-891339002
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that it works on the current commit but fails when merged into master. Can you try rebasing and seeing if it builds? Likely there has been an incompatible dependency update in the meantime.
