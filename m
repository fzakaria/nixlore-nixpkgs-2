From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aioitertools: fix python 3.10
Date: Tue, 11 Jan 2022 16:34:29 +0000
Message-ID: <154529.r849449386@nixpkgs.nixlore.dev>
In-Reply-To: <154529@nixpkgs.nixlore.dev>
References: <154529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154529#pullrequestreview-849449386
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/154529

1 package failed to build:
python310Packages.s3fs

2 packages built:
python310Packages.aiobotocore python310Packages.aioitertools
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
