From: "curbengh" <curbengh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cloudflared: init
Date: Thu, 01 Jul 2021 12:35:10 +0000
Message-ID: <123432.c872209255@nixpkgs.nixlore.dev>
In-Reply-To: <123432@nixpkgs.nixlore.dev>
References: <123432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123432#issuecomment-872209255
X-GitHub-Login: curbengh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current state supports a majority of use cases, but cloudflared supports [many options](https://developers.cloudflare.com/cloudflare-one/connections/connect-apps/configuration/config). Option can also be root or [origin](https://developers.cloudflare.com/cloudflare-one/connections/connect-apps/configuration/ingress#origin-configurations) level.
