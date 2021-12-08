From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katago: 1.9.1 -> 1.10.0
Date: Wed, 08 Dec 2021 16:57:11 +0000
Message-ID: <149277.c988993682@nixpkgs.nixlore.dev>
In-Reply-To: <149277@nixpkgs.nixlore.dev>
References: <149277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149277#issuecomment-988993682
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing for the same reason as #144364

There's new TensorRT engine (but nixpkgs support doesn't seem to be quite there yet), but the big problem is that the githash needs to be manually updated.  I'll submit a PR with the githash update but *without* the tensorRT stuff.
