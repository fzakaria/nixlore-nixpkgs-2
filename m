From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-vpn: 2022.2 -> 2022.3
Date: Sun, 14 Aug 2022 09:51:28 +0000
Message-ID: <185983.c1214323193@nixpkgs.nixlore.dev>
In-Reply-To: <185983@nixpkgs.nixlore.dev>
References: <185983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185983#issuecomment-1214323193
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update seems to have caused some networking issues on my setup.
Some requests time out or fail while others continue to work.
Rolling back my config to previous derivation resolves the issue for me.
