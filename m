From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sundials: 5.1.0 -> 5.3.0
Date: Wed, 24 Jun 2020 21:56:42 +0000
Message-ID: <91441.r437035110@nixpkgs.nixlore.dev>
In-Reply-To: <91441@nixpkgs.nixlore.dev>
References: <91441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91441#pullrequestreview-437035110
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/91441
1 package failed to build:
python27Packages.scikits-odes

3 packages built:
python37Packages.scikits-odes python38Packages.scikits-odes sundials
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
