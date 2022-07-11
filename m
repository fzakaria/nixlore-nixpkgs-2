From: "dnr" <dnr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: fix bluetooth for system-wide configuration
Date: Mon, 11 Jul 2022 04:08:47 +0000
Message-ID: <181026.r1033774151@nixpkgs.nixlore.dev>
In-Reply-To: <181026@nixpkgs.nixlore.dev>
References: <181026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181026#pullrequestreview-1033774151
X-GitHub-Login: dnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ah, nice. I only looked in `main.lua.d` when I did my change and missed this one.

The default wireplumber configs are quite a maze.. makes the nixos module system look simple by comparison :)

Reviewed-by: dnr <dnr@users.noreply.github.com>
