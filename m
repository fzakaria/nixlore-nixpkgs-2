From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [20.09] Backport ZFS update in preparation for 5.10 bump
Date: Sun, 17 Jan 2021 09:56:45 +0000
Message-ID: <108944.c761763901@nixpkgs.nixlore.dev>
In-Reply-To: <108944@nixpkgs.nixlore.dev>
References: <108944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108944#issuecomment-761763901
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, now it's duplicated across release-20.09 (this PR) and staging-20.09 (c0216833f23c756615995e6d3b1af40bfae05904). But I guess that won't be a problem, since they're the same thing.
EDIT: nvm, I missed some bits on the staging backport…
