From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute2: 6.0.0 -> 6.1.0
Date: Sat, 24 Dec 2022 14:14:53 +0000
Message-ID: <206932.c1364536384@nixpkgs.nixlore.dev>
In-Reply-To: <206932@nixpkgs.nixlore.dev>
References: <206932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206932#issuecomment-1364536384
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change looks good but it needs to target `staging` branch as it rebuilds too many packages for small `master` updates.
