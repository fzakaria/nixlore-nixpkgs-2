From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: disable MemoryDenyWriteExecute for pkgs.openresty
Date: Wed, 13 Oct 2021 15:34:06 +0000
Message-ID: <141408.c942425899@nixpkgs.nixlore.dev>
In-Reply-To: <141408@nixpkgs.nixlore.dev>
References: <141408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141408#issuecomment-942425899
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the test to openresty as `passthru.tests`.
