From: "h0m1" <h0m1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: 10.0.18 -> 10.5
Date: Wed, 14 Jul 2021 07:49:14 +0000
Message-ID: <130085.c879675525@nixpkgs.nixlore.dev>
In-Reply-To: <130085@nixpkgs.nixlore.dev>
References: <130085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130085#issuecomment-879675525
X-GitHub-Login: h0m1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it just me or with this update tor network settings page doesn't work? Checked the same on arch and works fine there.

You are right. The network settings page does not work.

My first test was made in a fhs-environment in nix. There it works.

So far I don't know what is the reason.
