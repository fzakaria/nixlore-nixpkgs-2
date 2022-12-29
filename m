From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: 7.5.1 -> 7.5.2
Date: Thu, 29 Dec 2022 20:44:53 +0000
Message-ID: <208185.c1367576612@nixpkgs.nixlore.dev>
In-Reply-To: <208185@nixpkgs.nixlore.dev>
References: <208185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208185#issuecomment-1367576612
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why does it not go into master directly?

Per the [staging workflow](https://github.com/NixOS/rfcs/blob/master/rfcs/0026-staging-workflow.md) it appears this is where security fixes go since this is a stabilization fix that will be backported to 22.11.
