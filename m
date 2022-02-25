From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcftools: 1.14 -> 1.15
Date: Fri, 25 Feb 2022 19:12:01 +0000
Message-ID: <161300.r894063307@nixpkgs.nixlore.dev>
In-Reply-To: <161300@nixpkgs.nixlore.dev>
References: <161300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161300#pullrequestreview-894063307
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/161300

2 packages failed to build:
python310Packages.cnvkit python39Packages.cnvkit

8 packages built:
bcftools deeptools python310Packages.HTSeq python310Packages.pysam python39Packages.HTSeq python39Packages.pysam tebreak truvari
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
