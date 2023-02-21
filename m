From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/caddy: add support for reload
Date: Tue, 21 Feb 2023 21:12:17 +0000
Message-ID: <217536.c1439100028@nixpkgs.nixlore.dev>
In-Reply-To: <217536@nixpkgs.nixlore.dev>
References: <217536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217536#issuecomment-1439100028
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you add a test for this, [like we have for NGINX](https://github.com/NixOS/nixpkgs/blob/ffdae3d38630564a8578143a2e66353f3b44f291/nixos/tests/nginx.nix#L102-L108)?

@winterqt Done.

@IndeedNotJames that’s a good point. I’ve added a note to the `enableReload` option, do you think that’s enough?
