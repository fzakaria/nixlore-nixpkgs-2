From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: fix starting containers with a local connection
Date: Wed, 19 Jul 2023 08:02:15 +0000
Message-ID: <244290.c1641613893@nixpkgs.nixlore.dev>
In-Reply-To: <244290@nixpkgs.nixlore.dev>
References: <244290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244290#issuecomment-1641613893
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm taking a look but we might need to also patch docker-compose https://github.com/docker/compose/pull/10810
