From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zasm: 4.2.6 -> 4.4.7, fix darwin build and cross-compilation
Date: Wed, 17 Feb 2021 16:05:55 +0000
Message-ID: <113402.c780663145@nixpkgs.nixlore.dev>
In-Reply-To: <113402@nixpkgs.nixlore.dev>
References: <113402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113402#issuecomment-780663145
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I vaguely remember that I had some issues with this as well when I was originally packaging this and that's why I ended up restricting platforms so much. Anyway I think we should try to make this work at least for x86 Darwin and Linux.
