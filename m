From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwarfs: 0.6.1 -> 0.6.2
Date: Mon, 24 Oct 2022 17:55:11 +0000
Message-ID: <197592.c1289387056@nixpkgs.nixlore.dev>
In-Reply-To: <197592@nixpkgs.nixlore.dev>
References: <197592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197592#issuecomment-1289387056
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not build on `aarch64-linux`, looks like due to a regression in folly.
