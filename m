From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.python-engineio: 4.6.1 -> 4.7.1
Date: Sun, 17 Sep 2023 19:16:39 +0000
Message-ID: <255368.c1722546295@nixpkgs.nixlore.dev>
In-Reply-To: <255368@nixpkgs.nixlore.dev>
References: <255368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255368#issuecomment-1722546295
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like this breaks flask-socketio?

Yes, it does.

I guess that I have to do some work on the inputs first, like https://github.com/NixOS/nixpkgs/pull/255732
