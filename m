From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shellhub-agent: 0.9.2 -> 0.9.3
Date: Sat, 16 Jul 2022 03:00:18 +0000
Message-ID: <181489.c1186074752@nixpkgs.nixlore.dev>
In-Reply-To: <181489@nixpkgs.nixlore.dev>
References: <181489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181489#issuecomment-1186074752
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw gitUpdater will not work for this package, it doesn't handle vendorSha256 and may stop r-ryantm from opening a correct PR.
