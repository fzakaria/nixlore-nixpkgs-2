From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/plasma5: make it run using systemd and wayland
Date: Fri, 06 Aug 2021 12:21:55 +0000
Message-ID: <117102.c894222887@nixpkgs.nixlore.dev>
In-Reply-To: <117102@nixpkgs.nixlore.dev>
References: <117102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117102#issuecomment-894222887
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW my session does not die on me when I do `nixos-rebuild test` on wayland with this PR and the runUsingSystemd option enabled on top of current nixos-unstable (5a82107).
