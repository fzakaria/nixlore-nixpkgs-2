From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.B4dM4n.vscode-nixpkgs-fmt: fix
Date: Mon, 31 May 2021 06:34:59 +0000
Message-ID: <125021.c851227689@nixpkgs.nixlore.dev>
In-Reply-To: <125021@nixpkgs.nixlore.dev>
References: <125021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125021#issuecomment-851227689
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I does not affect the build.
I thought about adding this since nixpkgs-fmt is required at runtime.
Otherwise the extension will rely on the user's system's nixpkgs-fmt.
There might be a better way to do this.
I should have put more informations in the description, my bad.
