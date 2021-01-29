From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloak: 11.0.3 -> 12.0.2
Date: Fri, 29 Jan 2021 12:20:20 +0000
Message-ID: <111132.c769772959@nixpkgs.nixlore.dev>
In-Reply-To: <111132@nixpkgs.nixlore.dev>
References: <111132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111132#issuecomment-769772959
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff LGTM. Does it have any breaking changes?

I don't think so, [upgrade documentation](https://www.keycloak.org//docs/latest/upgrading/index.html#migrating-to-12-0-2) only mention new features/options.
On an existing deployment, I switched to this new version without any issue.
