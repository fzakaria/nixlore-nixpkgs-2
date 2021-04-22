From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-lfs: configure repository and install git-lfs purely
Date: Thu, 22 Apr 2021 23:11:09 +0000
Message-ID: <120270.c825244793@nixpkgs.nixlore.dev>
In-Reply-To: <120270@nixpkgs.nixlore.dev>
References: <120270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120270#issuecomment-825244793
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~We can't use a wrapper here?~~

I don't think so because it writes that path into configs but I don't really want to patch this in.
