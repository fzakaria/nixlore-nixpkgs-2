From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.commoncode: 21.8.27 -> 21.8.31
Date: Thu, 23 Sep 2021 06:23:53 +0000
Message-ID: <139101.r761625527@nixpkgs.nixlore.dev>
In-Reply-To: <139101@nixpkgs.nixlore.dev>
References: <139101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139101#pullrequestreview-761625527
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/139101

2 packages failed to build:
python38Packages.scancode-toolkit python39Packages.scancode-toolkit

18 packages built:
python38Packages.commoncode python38Packages.debian-inspector python38Packages.extractcode python38Packages.extractcode-7z python38Packages.extractcode-libarchive python38Packages.plugincode python38Packages.tern python38Packages.typecode python38Packages.typecode-libmagic python39Packages.commoncode python39Packages.debian-inspector python39Packages.extractcode python39Packages.extractcode-7z python39Packages.extractcode-libarchive python39Packages.plugincode python39Packages.tern python39Packages.typecode python39Packages.typecode-libmagic
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
