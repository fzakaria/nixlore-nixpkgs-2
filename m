From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchPypi -> fetchFromPyPI
Date: Fri, 19 Nov 2021 14:31:54 +0000
Message-ID: <146564.r811277737@nixpkgs.nixlore.dev>
In-Reply-To: <146564@nixpkgs.nixlore.dev>
References: <146564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146564#pullrequestreview-811277737
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the new fetcher will probably break nix-update, nixpkgs-update and nix-prefetch-url.
