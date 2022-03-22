From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSUserEnv: fix error when share/glib-2.0/schemas is a link
Date: Tue, 22 Mar 2022 17:55:17 +0000
Message-ID: <164420.c1075448171@nixpkgs.nixlore.dev>
In-Reply-To: <164420@nixpkgs.nixlore.dev>
References: <164420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164420#issuecomment-1075448171
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No new failures 

Tested ssb-framework with `XDG_DATA_DIRS= ./result/bin/ssb-patchwork` and i was able to open the file dialogue

Thanks!
