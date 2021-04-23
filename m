From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-lfs: configure repository and install git-lfs purely
Date: Fri, 23 Apr 2021 05:28:42 +0000
Message-ID: <120270.c825396822@nixpkgs.nixlore.dev>
In-Reply-To: <120270@nixpkgs.nixlore.dev>
References: <120270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120270#issuecomment-825396822
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there's a home-manager module which install this correctly for you in your ~/.gitconfig. Not sure if we should be augmenting the base application in this fashion.
