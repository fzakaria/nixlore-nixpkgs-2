From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: 2.0.0 -> 3.0.0
Date: Tue, 26 Jan 2021 22:34:33 +0000
Message-ID: <110895.r576819591@nixpkgs.nixlore.dev>
In-Reply-To: <110895@nixpkgs.nixlore.dev>
References: <110895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110895#pullrequestreview-576819591
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/110895

2 packages failed to build:
python37Packages.intake python38Packages.intake

12 packages built:
arrow-cpp python37Packages.datasets python37Packages.google-cloud-bigquery python37Packages.ibis-framework python37Packages.pyarrow python37Packages.tokenizers python37Packages.transformers python38Packages.datasets python38Packages.google-cloud-bigquery python38Packages.pyarrow python38Packages.tokenizers python38Packages.transformers
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
