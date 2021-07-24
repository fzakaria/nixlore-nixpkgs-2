From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-icons: fix icons not installed when documentation disabled
Date: Sat, 24 Jul 2021 05:41:17 +0000
Message-ID: <131305.r714208134@nixpkgs.nixlore.dev>
In-Reply-To: <131305@nixpkgs.nixlore.dev>
References: <131305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131305#pullrequestreview-714208134
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

this doesn't install it for wayland but neither did the previous one so LGTM
as wayland gets more popular we should create a gui-common module

Reviewed-by: Artturin <Artturin@users.noreply.github.com>
