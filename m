From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/test-driver: fix #153766
Date: Mon, 24 Jan 2022 17:43:46 +0000
Message-ID: <153866.c1020369154@nixpkgs.nixlore.dev>
In-Reply-To: <153866@nixpkgs.nixlore.dev>
References: <153866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153866#issuecomment-1020369154
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, i tend to prefer the other PR, because it is already cleaned out from env var usage, and doesn't mix in the image stuff (which should be individually tested and merged for the record imho).
