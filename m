From: "stehessel" <stehessel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kube-linter: 0.6.0 -> 0.6.1
Date: Sat, 01 Apr 2023 18:01:05 +0000
Message-ID: <224235.c1493060799@nixpkgs.nixlore.dev>
In-Reply-To: <224235@nixpkgs.nixlore.dev>
References: <224235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224235#issuecomment-1493060799
X-GitHub-Login: stehessel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
changelog   = "https://github.com/stackrox/kube-linter/releases/tag/${version}";
```

I guess this needs to be `v${version}` now? Curious that the tag naming scheme was changed.
