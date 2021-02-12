From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mastodon,nixos/mastodon: init at 3.3.0
Date: Fri, 12 Feb 2021 13:42:56 +0000
Message-ID: <112898.rc575231105@nixpkgs.nixlore.dev>
In-Reply-To: <112898.patch.0640c215635b@nixpkgs.nixlore.dev>
References: <112898@nixpkgs.nixlore.dev> <112898.patch.0640c215635b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112898#discussion_r575231105
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mastodon/update.sh b/pkgs/servers/mastodon/update.sh
> @@ -0,0 +1,121 @@
> +#!/bin/sh

```suggestion
#!/usr/bin/env bash
```
