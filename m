From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: make $tool-prefixed `cpp` wrapping unconditional
Date: Fri, 17 Mar 2023 18:07:10 +0000
Message-ID: <221700.c1474219974@nixpkgs.nixlore.dev>
In-Reply-To: <221700@nixpkgs.nixlore.dev>
References: <221700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221700#issuecomment-1474219974
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on `pkgsStatic.glib` with content-addressed derivations enabled. The patch does not change generated wrapper.
