From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.apple-weatherkit: init at 1.0.3
Date: Tue, 10 Oct 2023 03:26:34 +0000
Message-ID: <255541.c1754293320@nixpkgs.nixlore.dev>
In-Reply-To: <255541@nixpkgs.nixlore.dev>
References: <255541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255541#issuecomment-1754293320
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also this works for me if I add `pyjwt.optional-dependencies.crypto` to the deps list (and bump the version to 1.0.4).
