From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Mon, 23 Aug 2021 23:12:49 +0000
Message-ID: <135477.c904196389@nixpkgs.nixlore.dev>
In-Reply-To: <135477@nixpkgs.nixlore.dev>
References: <135477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135477#issuecomment-904196389
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is an inkscape faillure on x86_64-darwin, but the logs are truncated https://hydra.nixos.org/build/150411382/log
There is a qtmultimedia failure, but the logs are truncated as well https://hydra.nixos.org/build/150411176/log
I'm not sure what those are building exactly (if it's inkscape or inkscape with extensions), I'll start with inkscape locally and see what I can find.
