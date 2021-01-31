From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/chrony: add types
Date: Sun, 31 Jan 2021 23:36:32 +0000
Message-ID: <110686.c770472314@nixpkgs.nixlore.dev>
In-Reply-To: <110686@nixpkgs.nixlore.dev>
References: <110686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110686#issuecomment-770472314
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`initstepslew.threshold` should be a `float`, not an `int`.
