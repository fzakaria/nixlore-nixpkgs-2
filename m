From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yosys: 0.12+54 -> 0.15
Date: Tue, 08 Mar 2022 14:41:24 +0000
Message-ID: <160342.c1061849248@nixpkgs.nixlore.dev>
In-Reply-To: <160342@nixpkgs.nixlore.dev>
References: <160342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160342#issuecomment-1061849248
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure? The old yosys doesn't compile with the new abc and the new yosys doesn't compile with the old abc. It has also been done in one commit before, for example in a79ca33d94fb577cbd30bb8c641fa020098f915a.
