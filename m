From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: 27.2.0 -> 27.2.1
Date: Fri, 25 Feb 2022 18:53:16 +0000
Message-ID: <161361.r894046429@nixpkgs.nixlore.dev>
In-Reply-To: <161361@nixpkgs.nixlore.dev>
References: <161361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161361#pullrequestreview-894046429
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/161361

1 package failed to build:
obs-studio-plugins.obs-ndi

8 packages built:
obs-studio obs-studio-plugins.looking-glass-obs obs-studio-plugins.obs-gstreamer obs-studio-plugins.obs-move-transition obs-studio-plugins.obs-multi-rtmp obs-studio-plugins.obs-nvfbc obs-studio-plugins.obs-websocket obs-studio-plugins.wlrobs
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
