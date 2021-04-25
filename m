From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nheko: 0.8.1 -> 0.8.2
Date: Sun, 25 Apr 2021 09:10:54 +0000
Message-ID: <119962.c826288366@nixpkgs.nixlore.dev>
In-Reply-To: <119962@nixpkgs.nixlore.dev>
References: <119962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119962#issuecomment-826288366
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nheko is the only consumer of lmdbxx. I don't think we need an older version of library that is not used anywhere.
