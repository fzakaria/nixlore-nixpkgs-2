From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim compiles against Lua 5.1 instead of luajit on aarch64-darwin
Date: Wed, 07 Jul 2021 14:42:52 +0000
Message-ID: <128959.c875664186@nixpkgs.nixlore.dev>
In-Reply-To: <128959@nixpkgs.nixlore.dev>
References: <128959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128959#issuecomment-875664186
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reopening, since this will again be the case once #129543 is merged.
By some reason builds with luajit on aarch64 still fail and I do not know why.
As explained in https://github.com/NixOS/nixpkgs/issues/129099#issuecomment-875662966, simply updating luajit does not help.
