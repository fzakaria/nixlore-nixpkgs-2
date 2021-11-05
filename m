From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: 3.9.0 -> 3.12.0
Date: Fri, 05 Nov 2021 20:18:44 +0000
Message-ID: <143930.c962194779@nixpkgs.nixlore.dev>
In-Reply-To: <143930@nixpkgs.nixlore.dev>
References: <143930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143930#issuecomment-962194779
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cc: @SuperSandro2000 I'd like to merge this, any last thoughts on a better fix than `GIT_SSL_CAINFO` as you commented on above?

Should be fine like it currently is. There are bigger problems with this package for example all the things it downloads from the internet.
