From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapGAppsHook: use makeBinaryWrapper
Date: Tue, 15 Mar 2022 19:05:15 +0000
Message-ID: <164163.c1068356844@nixpkgs.nixlore.dev>
In-Reply-To: <164163@nixpkgs.nixlore.dev>
References: <164163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164163#issuecomment-1068356844
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the goal is to totally switch most things to binary wrappers we should also not layer them.

I'm not seeing the connection, I think these are independent questions.

To be clear, when I said "the basic motivation" I meant what motivated **me** to make this PR. I'm not saying we shouldn't unlayer the wrappers, or that this is the only way to fix thunar, but it seemed like a logical step forward.
