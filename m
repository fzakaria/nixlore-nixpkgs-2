From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-bin: 89.0.1 -> 90.0, firefox-esr: 78.11.0esr -> 78.12.0esr
Date: Tue, 13 Jul 2021 16:47:20 +0000
Message-ID: <130084.c879242913@nixpkgs.nixlore.dev>
In-Reply-To: <130084@nixpkgs.nixlore.dev>
References: <130084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130084#issuecomment-879242913
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's apparently some fontconfig regression on current NixPkgs master, reportedly fixed by https://github.com/NixOS/nixpkgs/pull/129675 so I suspect that might've caused it.
