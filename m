From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjcat: 0.1.6 -> 0.1.7
Date: Mon, 17 May 2021 20:51:08 +0000
Message-ID: <122406.r661414858@nixpkgs.nixlore.dev>
In-Reply-To: <122406@nixpkgs.nixlore.dev>
References: <122406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122406#pullrequestreview-661414858
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/122406

2 packages marked as broken and skipped:
libsForQt512.discover libsForQt514.discover

1 package failed to build:
libsForQt5.discover

4 packages built:
fwupd gnome-firmware-updater gnome.gnome-software libjcat
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
