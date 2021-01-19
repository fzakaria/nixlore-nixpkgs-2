From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.{mocket,samsunsgtvws,segments,csvw}: update
Date: Tue, 19 Jan 2021 18:14:29 +0000
Message-ID: <109515.r571520189@nixpkgs.nixlore.dev>
In-Reply-To: <109515@nixpkgs.nixlore.dev>
References: <109515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109515#pullrequestreview-571520189
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/109515

2 packages marked as broken and skipped:
python39Packages.geoip2 python39Packages.sopel

1 package failed to build:
tts

22 packages built:
python37Packages.clldutils python37Packages.csvw python37Packages.geoip2 python37Packages.mocket python37Packages.phonemizer python37Packages.samsungtvws python37Packages.segments python37Packages.sopel python38Packages.clldutils python38Packages.csvw python38Packages.geoip2 python38Packages.mocket python38Packages.phonemizer python38Packages.samsungtvws python38Packages.segments python38Packages.sopel python39Packages.clldutils python39Packages.csvw python39Packages.mocket python39Packages.phonemizer python39Packages.samsungtvws python39Packages.segments
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
