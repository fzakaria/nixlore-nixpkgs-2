From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGoModule: only preBuild is passed to go-module
Date: Tue, 27 Dec 2022 23:32:03 +0000
Message-ID: <208036.c1366259665@nixpkgs.nixlore.dev>
In-Reply-To: <208036@nixpkgs.nixlore.dev>
References: <208036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208036#issuecomment-1366259665
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yep, no rush. I opened the issue half to document what went wrong, so that other people searching this might find it. I am also happy to help, if you can sketch out what your proposed solution would be, e.g. my naive `modPreBuild` suggestion.
