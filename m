From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vector: 0.10.0 -> 0.11.0
Date: Tue, 02 Feb 2021 18:57:05 +0000
Message-ID: <107557.c771891095@nixpkgs.nixlore.dev>
In-Reply-To: <107557@nixpkgs.nixlore.dev>
References: <107557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107557#issuecomment-771891095
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cargo update is not deterministic, as its result depends on network.

yes, it might result in introduction of another `cargoSha256`
