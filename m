From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-nextest: skip breaking tests
Date: Tue, 08 Nov 2022 20:26:01 +0000
Message-ID: <199810.r1172790516@nixpkgs.nixlore.dev>
In-Reply-To: <199810@nixpkgs.nixlore.dev>
References: <199810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199810#pullrequestreview-1172790516
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. It might be possible to skip less tests by adding https://github.com/nextest-rs/nextest/commit/e7a1583fdd6da5a61129e885694cb813ec27eb52 as a patch, but that's maybe a small detail.

Reviewed-by: erdnaxe <erdnaxe@users.noreply.github.com>
