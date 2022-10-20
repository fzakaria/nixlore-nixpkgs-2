From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immudb: 1.3.2 -> 1.4.0
Date: Thu, 20 Oct 2022 21:13:06 +0000
Message-ID: <195822.c1286159098@nixpkgs.nixlore.dev>
In-Reply-To: <195822@nixpkgs.nixlore.dev>
References: <195822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195822#issuecomment-1286159098
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WFM, macos 10.15 & nixos x86_64.

But this package is missing a `meta.platforms` attribute. Suggest `lib.platforms.unix`.
