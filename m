From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: 2021.1.2 -> 2021.1.3
Date: Sat, 16 Jan 2021 03:05:51 +0000
Message-ID: <109463.c761301532@nixpkgs.nixlore.dev>
In-Reply-To: <109463@nixpkgs.nixlore.dev>
References: <109463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109463#issuecomment-761301532
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is expected. You'd have to use the module as it inherits additional packages depending on its configuration.
