From: "kimat" <kimat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyPackages: add standard
Date: Tue, 11 Apr 2023 17:26:49 +0000
Message-ID: <215167.c1503811588@nixpkgs.nixlore.dev>
In-Reply-To: <215167@nixpkgs.nixlore.dev>
References: <215167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215167#issuecomment-1503811588
X-GitHub-Login: kimat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just rebased this branch & retested compilation of all packages that depend on this change.
The new standard version requires pinning in the `Gemfile` cf. https://github.com/testdouble/standard/releases/tag/v0.0.36.1.
