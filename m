From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pantheon.xdg-desktop-portal-pantheon: 1.1.0 -> 1.2.0
Date: Fri, 28 Oct 2022 05:45:06 +0000
Message-ID: <198097.c1294489551@nixpkgs.nixlore.dev>
In-Reply-To: <198097@nixpkgs.nixlore.dev>
References: <198097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198097#issuecomment-1294489551
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe explicitly pull in xorg.libX11 per https://github.com/elementary/portals/commit/300563116bde8b33d92b1e312f35761d6bfb9e23.
