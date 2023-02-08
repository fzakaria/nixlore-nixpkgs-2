From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Launch GameScope/Steam session from Display Manager
Date: Wed, 08 Feb 2023 13:20:47 +0000
Message-ID: <187507.r1289163082@nixpkgs.nixlore.dev>
In-Reply-To: <187507@nixpkgs.nixlore.dev>
References: <187507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187507#pullrequestreview-1289163082
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like mentioned in https://github.com/NixOS/nixpkgs/pull/187507#issuecomment-1353161605, having `programs.gamescope.enable` and not `programs.steam.gamescopeSession.enable` results in error.
