From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [gnome] Pantheon: drop dark style preference patch part 1
Date: Sun, 13 Mar 2022 04:40:50 +0000
Message-ID: <163828.c1066025161@nixpkgs.nixlore.dev>
In-Reply-To: <163828@nixpkgs.nixlore.dev>
References: <163828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163828#issuecomment-1066025161
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The flake invocation is good, it just looks like pantheon module is missing `xdg.portal.enable = true;`.
