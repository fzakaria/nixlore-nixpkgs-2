From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-ethereum: 1.10.21 -> 1.10.23
Date: Sun, 28 Aug 2022 08:55:57 +0000
Message-ID: <188523.r1087828464@nixpkgs.nixlore.dev>
In-Reply-To: <188523@nixpkgs.nixlore.dev>
References: <188523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188523#pullrequestreview-1087828464
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The error just means there's another Geth instance(or something else) using the `8551` Auth RPC port.

Reviewed-by: jakubgs <jakubgs@users.noreply.github.com>
