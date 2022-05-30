From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.celery: unmark as broken
Date: Mon, 30 May 2022 23:02:44 +0000
Message-ID: <175528.c1141527131@nixpkgs.nixlore.dev>
In-Reply-To: <175528@nixpkgs.nixlore.dev>
References: <175528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175528#issuecomment-1141527131
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think.. unless we can bump the ulimit on the darwin hydras, the only way would be to skip those tests on darwin...
