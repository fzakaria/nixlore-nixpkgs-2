From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mitmproxy: checks fail while building
Date: Sat, 30 Apr 2022 13:47:49 +0000
Message-ID: <170902.c1113992053@nixpkgs.nixlore.dev>
In-Reply-To: <170902@nixpkgs.nixlore.dev>
References: <170902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170902#issuecomment-1113992053
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could be a darwin issue. `nix-shell -p mitmproxy` works for me on x86_64.
