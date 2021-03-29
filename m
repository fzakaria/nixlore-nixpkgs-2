From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxkbcommon: build with wayland support tools
Date: Mon, 29 Mar 2021 10:51:48 +0000
Message-ID: <117656.c809282066@nixpkgs.nixlore.dev>
In-Reply-To: <117656@nixpkgs.nixlore.dev>
References: <117656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117656#issuecomment-809282066
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As mentioned in the first post, it's just to get the wayland tools.

I've read your comments but tbh I'm still not convinced (it's only one tool, or rather a subcommand, and it's an interactive "debugger"). I don't mind but I think we should at least state that in the commit message (to avoid someone reverting this due to concerns that this wasn't really worth it).
