From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.dash*: bump
Date: Fri, 07 Aug 2020 07:36:36 +0000
Message-ID: <94851.c670377112@nixpkgs.nixlore.dev>
In-Reply-To: <94851@nixpkgs.nixlore.dev>
References: <94851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94851#issuecomment-670377112
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python2 failure is from cryptography==3

```
https://github.com/NixOS/nixpkgs/pull/94851
1 package failed to build:
python27Packages.dash

11 packages built:
python27Packages.dash-core-components python27Packages.dash-renderer python27Packages.dash-table python37Packages.dash python37Packages.dash-core-components python37Packages.dash-renderer python37Packages.dash-table python38Packages.dash python38Packages.dash-core-components python38Packages.dash-renderer python38Packages.dash-table
```
