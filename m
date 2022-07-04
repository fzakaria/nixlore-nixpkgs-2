From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libstrangle: use direct nix store path in layer json
Date: Mon, 04 Jul 2022 18:40:01 +0000
Message-ID: <179636.r1027843726@nixpkgs.nixlore.dev>
In-Reply-To: <179636@nixpkgs.nixlore.dev>
References: <179636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179636#pullrequestreview-1027843726
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This won't load the 32bit lib for 32bit applications, but I think this is good to merge for the 64bit case :slightly_smiling_face:

Reviewed-by: kira-bruneau <kira-bruneau@users.noreply.github.com>
