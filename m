From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prisma: #135934 follow-up corrections
Date: Sat, 25 Sep 2021 11:15:58 +0000
Message-ID: <139298.c927106221@nixpkgs.nixlore.dev>
In-Reply-To: <139298@nixpkgs.nixlore.dev>
References: <139298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139298#issuecomment-927106221
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see.

taking it out of the node-packages will lead to some code-generation and might be a little controversial. But if it won't work properly without the versions being the same, then that's the only way.

Just so you don't despair, the js part is being worked on intensively at the moment to try to improve the workflow.
