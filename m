From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchmavenartifact: switch maven repository to https
Date: Sun, 29 Nov 2020 03:23:55 +0000
Message-ID: <93966.c735337415@nixpkgs.nixlore.dev>
In-Reply-To: <93966@nixpkgs.nixlore.dev>
References: <93966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93966#issuecomment-735337415
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please target master cause this does not trigger any rebuilds. Can you add the http variant back as an fallback with lower priority?
