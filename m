From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] searxng: move to pkgs/by-name, unstable-2023-07-19 -> unstable-2023-10-01
Date: Sun, 01 Oct 2023 15:36:43 +0000
Message-ID: <258008.c1742117615@nixpkgs.nixlore.dev>
In-Reply-To: <258008@nixpkgs.nixlore.dev>
References: <258008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258008#issuecomment-1742117615
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't really need to move it right now but as `searxng` in its current state does not support automatic migration to the new by-name hierarchy and I'm updating it anyway, I think it's appropriate to migrate it manually.
