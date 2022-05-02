From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.commoncode: 30.1.1 -> 30.2.0
Date: Mon, 02 May 2022 17:31:20 +0000
Message-ID: <171256.r959346565@nixpkgs.nixlore.dev>
In-Reply-To: <171256@nixpkgs.nixlore.dev>
References: <171256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171256#pullrequestreview-959346565
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/171256

2 packages failed to build:
python310Packages.scancode-toolkit python39Packages.scancode-toolkit

18 packages built:
python310Packages.commoncode python310Packages.debian-inspector python310Packages.extractcode python310Packages.extractcode-7z python310Packages.extractcode-libarchive python310Packages.plugincode python310Packages.tern python310Packages.typecode python310Packages.typecode-libmagic python39Packages.commoncode python39Packages.debian-inspector python39Packages.extractcode python39Packages.extractcode-7z python39Packages.extractcode-libarchive python39Packages.plugincode python39Packages.tern python39Packages.typecode python39Packages.typecode-libmagic
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
