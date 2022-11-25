From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gringo: remove at 4.5.4
Date: Fri, 25 Nov 2022 16:55:07 +0000
Message-ID: <202792.c1327707794@nixpkgs.nixlore.dev>
In-Reply-To: <202792@nixpkgs.nixlore.dev>
References: <202792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202792#issuecomment-1327707794
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would a line in the release notes be enough or is the eval-time error message also needed?

I don't think we have to add a line to the release notes. We only need an entry in `top-level/aliases.nix`.
