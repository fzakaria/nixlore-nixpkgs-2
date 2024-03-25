From: "alex800121" <alex800121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Bitfocus Companion
Date: Mon, 25 Mar 2024 04:49:35 +0000
Message-ID: <232941.c2017205020@nixpkgs.nixlore.dev>
In-Reply-To: <232941@nixpkgs.nixlore.dev>
References: <232941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232941#issuecomment-2017205020
X-GitHub-Login: alex800121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I attempted to package this app, but encountered some problem when vite needs a display server and cannot be run in a nix build sandbox, which is a headless environment.
