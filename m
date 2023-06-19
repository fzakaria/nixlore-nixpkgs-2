From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 6.17.1 -> 6.21.0, signal-desktop-beta: 6.18.0-beta.2 -> 6.22.0-beta.3
Date: Mon, 19 Jun 2023 20:54:59 +0000
Message-ID: <238639.c1597744177@nixpkgs.nixlore.dev>
In-Reply-To: <238639@nixpkgs.nixlore.dev>
References: <238639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238639#issuecomment-1597744177
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Janik-Haag Just out of curiosity, which OS are you running on? I've just double-checked and for me, on NixOS with nixpkgs dd4982554e18b936790da07c4ea2db7c7600f283 (2023-06-04 01:51:01) it works fine for me.

Maybe running it with `strace` could give a hint?
