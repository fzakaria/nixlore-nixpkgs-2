From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] undistract-me: init at unstable-2020-08-09
Date: Mon, 03 May 2021 13:54:13 +0000
Message-ID: <120800.c831274810@nixpkgs.nixlore.dev>
In-Reply-To: <120800@nixpkgs.nixlore.dev>
References: <120800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120800#issuecomment-831274810
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My argument is that the undistract-me logic would be better served in e.g. `nixos/modules/programs/bash/undistract-me.nix` rather than in `nixos/modules/programs/bash/bash.nix`.
