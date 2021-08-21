From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dokuwiki: add caddy webserver support
Date: Sat, 21 Aug 2021 16:36:13 +0000
Message-ID: <132551.c903141974@nixpkgs.nixlore.dev>
In-Reply-To: <132551@nixpkgs.nixlore.dev>
References: <132551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132551#issuecomment-903141974
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry to be adding more work for you.
Caddy has now support for a virtualHosts attribute in order to not override other configs.
When you have a moment, could you use that attribute ? (it would enable people to use caddy for other things)
