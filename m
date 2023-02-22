From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xgboost: 1.7.3 -> 1.7.4
Date: Wed, 22 Feb 2023 15:46:28 +0000
Message-ID: <216795.c1440285862@nixpkgs.nixlore.dev>
In-Reply-To: <216795@nixpkgs.nixlore.dev>
References: <216795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216795#issuecomment-1440285862
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mindavi - do you have a recommendation on unit tests like this? There appears to be some difference in threading between my local aarch64-darwin machine and whatever Borg is doing. As @trivialfis, the tests aren't really neede, so I'm about to simply disable them.
