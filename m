From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isync: Disable the XOAUTH2 support by default as it caused regressions
Date: Sun, 04 Jun 2023 20:20:58 +0000
Message-ID: <235959.r1461353247@nixpkgs.nixlore.dev>
In-Reply-To: <235959@nixpkgs.nixlore.dev>
References: <235959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235959#pullrequestreview-1461353247
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

As written elsewhere, I'm currently without a computer, so I'm just approving it as the current version breaks working setups.

I wonder whether `${cyrus_sasl}/lib/sasl2` exists on your system. It didn't exist on mine.

Reviewed-by: wentasah <wentasah@users.noreply.github.com>
