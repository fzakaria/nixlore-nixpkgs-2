From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create necessary Overlayfs directories in Stage 2 mount
Date: Thu, 08 Feb 2024 16:55:55 +0000
Message-ID: <186408.c1934543486@nixpkgs.nixlore.dev>
In-Reply-To: <186408@nixpkgs.nixlore.dev>
References: <186408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186408#issuecomment-1934543486
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by https://github.com/systemd/systemd/pull/30377 which should hopefully be landing in a nixpkgs version near you soon!
