From: "srid" <srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support building `osrm-backend` on macOS
Date: Wed, 05 Apr 2023 19:52:42 +0000
Message-ID: <224535.c1498034632@nixpkgs.nixlore.dev>
In-Reply-To: <224535@nixpkgs.nixlore.dev>
References: <224535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224535#issuecomment-1498034632
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@erictapen Yes, @aravindgopall is working on it. 

There is a more active fork of luabind here: https://github.com/Oberon00/luabind - how about we switch to using it? It'll obviate a bunch of patches as well.
