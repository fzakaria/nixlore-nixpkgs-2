From: "ralfbiedert" <ralfbiedert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: add globalConfig option
Date: Fri, 07 Jan 2022 13:22:57 +0000
Message-ID: <153729.c1007403637@nixpkgs.nixlore.dev>
In-Reply-To: <153729@nixpkgs.nixlore.dev>
References: <153729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153729#issuecomment-1007403637
X-GitHub-Login: ralfbiedert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pulling your branch and running `nixos-rebuild switch  -I nixpkgs=/root/nixpkgs/` with a `globalConfig` set works for me. I have HTTP/3 again. Thanks!
