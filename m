From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq-server: 3.8.9 -> 3.8.19
Date: Mon, 02 Aug 2021 06:41:02 +0000
Message-ID: <132242.c890764529@nixpkgs.nixlore.dev>
In-Reply-To: <132242@nixpkgs.nixlore.dev>
References: <132242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132242#issuecomment-890764529
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found this
https://www.rabbitmq.com/cli.html
that suggests something like `rabbitmq-diagnostics`

IMO any failure doesn't have to do with the elixir version change, those have been pretty minimal.

Also in my experience this package is abandoned, so if you feel like you have a fix that you want to merge, feel free to ping me. (I've only been a maintainer of the beam stuff for less than 6 months, though, so I might be wrong).

If you have any elixir related errors, feel free to post them here, I'm afraid I won't be much help, but whatever I can do, I'm happy to check.
