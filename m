From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotify-server: 2.1.4 -> 2.2.2
Date: Sun, 08 Jan 2023 11:15:15 +0000
Message-ID: <209473.r1239766255@nixpkgs.nixlore.dev>
In-Reply-To: <209473@nixpkgs.nixlore.dev>
References: <209473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209473#pullrequestreview-1239766255
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nixpkgs-review` happy on x86_64, server starts and works as expected.

https://github.com/gotify/server/releases/tag/v2.2.2
https://github.com/gotify/server/releases/tag/v2.2.1
https://github.com/gotify/server/releases/tag/v2.2.0
https://github.com/gotify/server/releases/tag/v2.1.7
https://github.com/gotify/server/releases/tag/v2.1.6
https://github.com/gotify/server/releases/tag/v2.1.5

Changelogs shows no breaking change, I think we can safely backport the upgrade.

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
