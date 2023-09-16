From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openobserve: init at 0.6.0
Date: Sat, 16 Sep 2023 08:52:27 +0000
Message-ID: <232891.c1722180611@nixpkgs.nixlore.dev>
In-Reply-To: <232891@nixpkgs.nixlore.dev>
References: <232891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232891#issuecomment-1722180611
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dit7ya the latest release has removed the custom vrl dependency that was a problem for the build
https://github.com/openobserve/openobserve/releases/tag/v0.5.3
(I had an issue opened about it and upstream notified me).
When you have a moment to update this, it should be good to go.
If for any reason you can't continue this, I'm happy to take over.
