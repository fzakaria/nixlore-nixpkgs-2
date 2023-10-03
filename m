From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] searxng: move to pkgs/by-name, unstable-2023-07-19 -> unstable-2023-10-01
Date: Tue, 03 Oct 2023 18:29:00 +0000
Message-ID: <258008.c1745506826@nixpkgs.nixlore.dev>
In-Reply-To: <258008@nixpkgs.nixlore.dev>
References: <258008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258008#issuecomment-1745506826
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated this to unstable-2023-10-01 now to include a fix for the new limiter: https://github.com/searxng/searxng/commit/d56b31d67473e0970bc457469b0cbec2e35f8b10. I've also added myself as maintainer to take care of possible future issues with the by-name hierarchy.
