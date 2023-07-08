From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.cachecontrol: 0.12.11 -> 0.13.1, pip-audit: 2.5.6 -> 2.6.0
Date: Sat, 08 Jul 2023 21:11:41 +0000
Message-ID: <241227.c1627496010@nixpkgs.nixlore.dev>
In-Reply-To: <241227@nixpkgs.nixlore.dev>
References: <241227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241227#issuecomment-1627496010
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rest of the failures are related to `cherrypy`. We should probably revert it for now.
