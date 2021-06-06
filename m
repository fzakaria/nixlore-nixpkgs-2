From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: 2021.05.16 -> 2021.06.06
Date: Sun, 06 Jun 2021 08:49:36 +0000
Message-ID: <125861.c855363484@nixpkgs.nixlore.dev>
In-Reply-To: <125861@nixpkgs.nixlore.dev>
References: <125861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125861#issuecomment-855363484
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit upset here that we've stopped so early to not care about `youtube-dl` on a stable NixOS anymore even though each of these releases fixes several extractors. Anyways, I fixed that by porting the last four bumps as 8cf076715b6c155ff8c16410922a790c1484dc8b, 96e68c87e6a042573581a9f903d0f236aa12589d, 551a3436cbffba17559d518a88c3e254f1bc2bf3 & b52409e65eb55d4f75ccf1561f4d87c1a43f7b2f to stable.
