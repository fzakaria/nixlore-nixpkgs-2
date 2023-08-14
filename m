From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aravis: 0.8.28 -> 0.8.30
Date: Mon, 14 Aug 2023 15:54:38 +0000
Message-ID: <248644.r1577154403@nixpkgs.nixlore.dev>
In-Reply-To: <248644@nixpkgs.nixlore.dev>
References: <248644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248644#pullrequestreview-1577154403
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested and working with a real USB3Vision camera on `aarch64-darwin` and `x86_64-linux`.

Tests do not pass on Darwin with the sandbox enabled due to an upstream issue related to networking but that is a minor issue for now.

Reviewed-by: tpwrules <tpwrules@users.noreply.github.com>
