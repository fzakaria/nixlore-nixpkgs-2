From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pykerberos: 1.2.1 -> 1.2.3.dev0
Date: Sat, 08 May 2021 20:53:03 +0000
Message-ID: <122119.r655021398@nixpkgs.nixlore.dev>
In-Reply-To: <122119@nixpkgs.nixlore.dev>
References: <122119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122119#pullrequestreview-655021398
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/122119

1 package marked as broken and skipped:
nagstamon

2 packages failed to build:
python38Packages.exchangelib python39Packages.exchangelib

8 packages built:
aws-adfs python38Packages.jenkinsapi python38Packages.pykerberos python38Packages.requests-kerberos python39Packages.aws-adfs python39Packages.jenkinsapi python39Packages.pykerberos python39Packages.requests-kerberos
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
