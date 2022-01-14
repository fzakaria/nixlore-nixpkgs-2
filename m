From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olm: 3.2.8 -> 3.2.9
Date: Fri, 14 Jan 2022 20:12:04 +0000
Message-ID: <154268.r853343446@nixpkgs.nixlore.dev>
In-Reply-To: <154268@nixpkgs.nixlore.dev>
References: <154268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154268#pullrequestreview-853343446
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/154268

1 package failed to build:
mautrix-facebook

23 packages built:
chatty go-neb gomuks matrix-commander matrixcli mautrix-signal mautrix-telegram mautrix-whatsapp mirage-im mtxclient neochat nheko olm opsdroid pantalaimon pantalaimon-headless purple-matrix python310Packages.matrix-nio python310Packages.python-olm python39Packages.matrix-nio python39Packages.python-olm weechatScripts.weechat-matrix weechatScripts.weechat-matrix-bridge
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
