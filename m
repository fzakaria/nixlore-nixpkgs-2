From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discourse: update to 3.0.1, update plugins and mail-receiver to latest versions
Date: Thu, 09 Feb 2023 15:29:59 +0000
Message-ID: <215244.c1424376380@nixpkgs.nixlore.dev>
In-Reply-To: <215244@nixpkgs.nixlore.dev>
References: <215244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215244#issuecomment-1424376380
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Thanks for working on this! We generally don't package the stable versions of Discourse, but the beta versions, to better follow upstream behavior. I've opened a PR (#215523) that updates to the latest beta version instead and fixes a few other issues. I realize that we don't have any step-by-step guide on how to update Discourse, so I've added that as well. I took the liberty of copying your line split fix and assigned you co-author - if you're not okay with that, just tell me.
