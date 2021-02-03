From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: 247.2 -> 247.3
Date: Wed, 03 Feb 2021 20:54:53 +0000
Message-ID: <111786.c772816413@nixpkgs.nixlore.dev>
In-Reply-To: <111786@nixpkgs.nixlore.dev>
References: <111786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111786#issuecomment-772816413
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I read correctly the changelog:
```
242fc1d261 network: fix IPv6PrivacyExtensions=kernel handling
```
it is now possible to revert the temporary solution of https://github.com/NixOS/nixpkgs/issues/106858
