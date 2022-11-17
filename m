From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune-unwrapped: 2021.11.08 -> 2022.10.31
Date: Thu, 17 Nov 2022 14:16:35 +0000
Message-ID: <198836.c1318704057@nixpkgs.nixlore.dev>
In-Reply-To: <198836@nixpkgs.nixlore.dev>
References: <198836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198836#issuecomment-1318704057
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it doesn't build on aarch64-linux, as it's a tier 2 platform it's blocking https://github.com/NixOS/rfcs/blob/master/rfcs/0046-platform-support-tiers.md#tier-2

Ping @NixOS/aarch64-maintainers for some help to unbreak it?
