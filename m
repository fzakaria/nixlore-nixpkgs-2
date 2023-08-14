From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.respx: 0.20.1 -> 0.20.2
Date: Mon, 14 Aug 2023 05:32:09 +0000
Message-ID: <248870.r1576094278@nixpkgs.nixlore.dev>
In-Reply-To: <248870@nixpkgs.nixlore.dev>
References: <248870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248870#pullrequestreview-1576094278
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The diff looks good.

- home-assistant-component-tests.influxdb
- home-assistant-component-tests.mqtt
- home-assistant-component-tests.tado

These are still broken in the master, and I have checked that there is no regression in others.

Reviewed-by: natsukium <natsukium@users.noreply.github.com>
