From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.apache-beam: fix build
Date: Fri, 28 Jan 2022 18:47:18 +0000
Message-ID: <156958.r866536234@nixpkgs.nixlore.dev>
In-Reply-To: <156958@nixpkgs.nixlore.dev>
References: <156958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156958#pullrequestreview-866536234
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/156958

2 packages failed to build:
python310Packages.apache-beam python310Packages.tensorflow-datasets

2 packages built:
python39Packages.apache-beam python39Packages.tensorflow-datasets
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
