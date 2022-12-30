From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: 7.5.1 -> 7.5.2
Date: Fri, 30 Dec 2022 15:02:18 +0000
Message-ID: <208185.c1367960732@nixpkgs.nixlore.dev>
In-Reply-To: <208185@nixpkgs.nixlore.dev>
References: <208185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208185#issuecomment-1367960732
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Per the [staging workflow](https://github.com/NixOS/rfcs/blob/master/rfcs/0026-staging-workflow.md?rgh-link-date=2022-12-29T20%3A44%3A53Z) it appears this is where security fixes go since this is a stabilization fix that will be backported to 22.11.

Only mass rebuilds go to staging and mass rebuild **with** security fixes go to staging-next.
