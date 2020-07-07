From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.tensorflow-estimator_2: 2.1.0 -> 2.2.0
Date: Tue, 07 Jul 2020 03:10:56 +0000
Message-ID: <92512.r443532600@nixpkgs.nixlore.dev>
In-Reply-To: <92512@nixpkgs.nixlore.dev>
References: <92512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92512#pullrequestreview-443532600
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/92512
3 packages failed to build:
python27Packages.tensorflow-bin_2 python37Packages.tensorflow-bin_2 python37Packages.tensorflow_2

3 packages built:
python27Packages.tensorflow-estimator_2 python37Packages.tensorflow-estimator_2 python38Packages.tensorflow-estimator_2
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
