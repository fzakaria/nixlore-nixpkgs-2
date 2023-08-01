From: "n0emis" <n0emis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] netbox: 3.5.6 -> 3.5.7 + migration fixes + upgrade NixOS test
Date: Tue, 01 Aug 2023 12:48:26 +0000
Message-ID: <246354.r1556918739@nixpkgs.nixlore.dev>
In-Reply-To: <246354@nixpkgs.nixlore.dev>
References: <246354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246354#pullrequestreview-1556918739
X-GitHub-Login: n0emis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This looks good so far. Do you know how if the preStart script stops, when a single command in it fails? otherwise we should add some error handling

Reviewed-by: n0emis <n0emis@users.noreply.github.com>
