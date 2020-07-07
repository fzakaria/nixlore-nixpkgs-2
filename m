From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.property-manager: 2.3.1 -> 3.0
Date: Tue, 07 Jul 2020 03:12:57 +0000
Message-ID: <92494.r443533181@nixpkgs.nixlore.dev>
In-Reply-To: <92494@nixpkgs.nixlore.dev>
References: <92494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92494#pullrequestreview-443533181
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/92494
9 packages failed to build:
executor python27Packages.executor python27Packages.rotate-backups python27Packages.update-dotdee python37Packages.executor python37Packages.rotate-backups python37Packages.update-dotdee rotate-backups update-dotdee

3 packages built:
python27Packages.property-manager python37Packages.property-manager python38Packages.property-manager
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
