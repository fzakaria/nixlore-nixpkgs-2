From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.aresponses: 2.0.0 -> 2.0.2
Date: Wed, 23 Dec 2020 17:47:31 +0000
Message-ID: <107458.r558143974@nixpkgs.nixlore.dev>
In-Reply-To: <107458@nixpkgs.nixlore.dev>
References: <107458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107458#pullrequestreview-558143974
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

regression in pyipp

```
https://github.com/NixOS/nixpkgs/pull/107458

3 packages failed to build:
python37Packages.pyipp python38Packages.pyipp python39Packages.pyipp

13 packages built:
python37Packages.adguardhome python37Packages.aresponses python37Packages.pyairvisual python37Packages.pyhaversion python37Packages.wled python38Packages.adguardhome python38Packages.aresponses python38Packages.pyairvisual python38Packages.pyhaversion python38Packages.wled python39Packages.adguardhome python39Packages.aresponses python39Packages.pyhaversion
```
