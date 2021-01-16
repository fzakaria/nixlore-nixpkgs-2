From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitcoin: 0.20.1 -> 0.21.0 + allow build without wallet
Date: Sat, 16 Jan 2021 20:41:20 +0000
Message-ID: <106837.r569966451@nixpkgs.nixlore.dev>
In-Reply-To: <106837@nixpkgs.nixlore.dev>
References: <106837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106837#pullrequestreview-569966451
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tests `bitcoind`, `blockbook-frontend` succeed.
All other relevant tests (`prometheus-exporters`, `wasabibackend`) were already broken before.

Reviewed-by: erikarvstedt <erikarvstedt@users.noreply.github.com>
