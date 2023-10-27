From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aravis: 0.8.28 -> 0.8.30
Date: Fri, 27 Oct 2023 15:17:59 +0000
Message-ID: <248644.r1702030186@nixpkgs.nixlore.dev>
In-Reply-To: <248644@nixpkgs.nixlore.dev>
References: <248644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248644#pullrequestreview-1702030186
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested and working with a real USB3Vision camera on aarch64-darwin and x86_64-linux.

Tests do not pass on Darwin with the sandbox enabled due to an upstream test that uses networking but that is a minor issue for now.

Reviewed-by: tpwrules <tpwrules@users.noreply.github.com>
