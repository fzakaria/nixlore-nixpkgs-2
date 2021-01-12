From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.virtual-display: 1.3.2 -> 2.0
Date: Tue, 12 Jan 2021 14:47:39 +0000
Message-ID: <109098.r566344317@nixpkgs.nixlore.dev>
In-Reply-To: <109098@nixpkgs.nixlore.dev>
References: <109098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109098#pullrequestreview-566344317
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/109098

1 package failed to build:
python39Packages.powerline

22 packages built:
autotiling flashfocus i3-balance-workspace i3-resurrect i3-wk-switch i3altlayout powerline python37Packages.i3ipc python37Packages.powerline python37Packages.py3status python37Packages.pytest-xvfb python37Packages.virtual-display python38Packages.i3ipc python38Packages.py3status python38Packages.pytest-xvfb python38Packages.virtual-display python39Packages.i3ipc python39Packages.py3status python39Packages.pytest-xvfb python39Packages.virtual-display raiseorlaunch sway-contrib.inactive-windows-transparency
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
