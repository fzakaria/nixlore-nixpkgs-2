From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.bids-validator: 1.5.7 -> 1.5.8
Date: Wed, 16 Dec 2020 19:16:40 +0000
Message-ID: <107051.r554005523@nixpkgs.nixlore.dev>
In-Reply-To: <107051@nixpkgs.nixlore.dev>
References: <107051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107051#pullrequestreview-554005523
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/107051

5 packages failed to build:
python37Packages.heudiconv python37Packages.nipype python37Packages.pybids python38Packages.nipype python38Packages.pybids

3 packages built:
python37Packages.bids-validator python38Packages.bids-validator python39Packages.bids-validator
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
