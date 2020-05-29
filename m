From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mini-graph-card: init at v0.9.3; mini-media-player: init at v1.8.1
Date: Fri, 29 May 2020 06:27:49 +0000
Message-ID: <89136.c635786386@nixpkgs.nixlore.dev>
In-Reply-To: <89136@nixpkgs.nixlore.dev>
References: <89136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89136#issuecomment-635786386
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the easiest ways to manage those is to have home-assistant manage the whole `www` directory in home-assistant (symlinkJoin ?).
