From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webkitgtk: fix build on aarch64-darwin
Date: Mon, 09 Aug 2021 12:32:33 +0000
Message-ID: <132273.c895184530@nixpkgs.nixlore.dev>
In-Reply-To: <132273@nixpkgs.nixlore.dev>
References: <132273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132273#issuecomment-895184530
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So you want to leave the original code from the snippet and add a `!stdenv.Aarch64` ?
I'm happy to test when you get to it.
