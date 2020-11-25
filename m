From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cargo-deny: 0.7.0 -> 0.8.5
Date: Wed, 25 Nov 2020 00:50:39 +0000
Message-ID: <94367.c733390204@nixpkgs.nixlore.dev>
In-Reply-To: <94367@nixpkgs.nixlore.dev>
References: <94367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94367#issuecomment-733390204
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like `cargo metadata` is missing in the environment during the tests...

Can you please add it or disable the test? This also errors on linux.
