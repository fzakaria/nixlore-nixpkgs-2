From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.aiobotocore: 2.1.0 -> 2.1.1
Date: Sat, 12 Feb 2022 16:47:55 +0000
Message-ID: <159486.r880871563@nixpkgs.nixlore.dev>
In-Reply-To: <159486@nixpkgs.nixlore.dev>
References: <159486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159486#pullrequestreview-880871563
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/159486

2 packages failed to build:
python310Packages.s3fs python39Packages.s3fs

3 packages built:
home-assistant-component-tests.aws python310Packages.aiobotocore python39Packages.aiobotocore
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
