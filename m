From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.cmarkgfm: 0.5.2 -> 0.5.3
Date: Wed, 24 Mar 2021 17:31:32 +0000
Message-ID: <116308.r620025247@nixpkgs.nixlore.dev>
In-Reply-To: <116308@nixpkgs.nixlore.dev>
References: <116308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116308#pullrequestreview-620025247
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also found some failing packages simply requiring `chardet` and others look good now, I guess to be sure we could rebase this PR on the `chardet` PR and relaunch the build bot
