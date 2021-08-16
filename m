From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.bids-validator: 1.7.2 -> 1.8.0
Date: Mon, 16 Aug 2021 15:19:49 +0000
Message-ID: <134227.r730841456@nixpkgs.nixlore.dev>
In-Reply-To: <134227@nixpkgs.nixlore.dev>
References: <134227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134227#pullrequestreview-730841456
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff LGTM

```
https://github.com/NixOS/nixpkgs/pull/134227

4 packages failed to build:
python38Packages.nipype python38Packages.pybids python39Packages.nipype python39Packages.pybids

2 packages built:
python38Packages.bids-validator python39Packages.bids-validator
```

opened https://github.com/NixOS/nixpkgs/pull/134333 as upstream doesn't support latest sqlalchemy

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
