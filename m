From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeipmi: 1.6.5 -> 1.6.6
Date: Thu, 24 Sep 2020 03:49:43 +0000
Message-ID: <98512.r495199853@nixpkgs.nixlore.dev>
In-Reply-To: <98512@nixpkgs.nixlore.dev>
References: <98512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98512#pullrequestreview-495199853
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/98512
3 packages failed to build:
python27Packages.pyslurm python37Packages.pyslurm python38Packages.pyslurm

5 packages built:
freeipmi netdata nut slurm slurm-spank-x11
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
