From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multipath-tools: 0.9.4 -> 0.9.6
Date: Sat, 16 Sep 2023 00:46:50 +0000
Message-ID: <255388.r1629875968@nixpkgs.nixlore.dev>
In-Reply-To: <255388@nixpkgs.nixlore.dev>
References: <255388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255388#pullrequestreview-1629875968
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built `xsos` and `lvm2.override { enableMultipath = true; }`

https://github.com/opensvc/multipath-tools/compare/0.9.4...0.9.6

Reviewed-by: Artturin <Artturin@users.noreply.github.com>
