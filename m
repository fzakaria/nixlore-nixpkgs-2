From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: 1.0.0 -> 1.0.1
Date: Fri, 09 Oct 2020 01:32:47 +0000
Message-ID: <99994.r505293597@nixpkgs.nixlore.dev>
In-Reply-To: <99994@nixpkgs.nixlore.dev>
References: <99994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99994#pullrequestreview-505293597
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/99994
3 packages failed to build:
python37Packages.google_cloud_bigquery python37Packages.ibis-framework python38Packages.google_cloud_bigquery

7 packages built:
arrow-cpp python37Packages.datasets python37Packages.intake python37Packages.pyarrow python38Packages.datasets python38Packages.intake python38Packages.pyarrow
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
