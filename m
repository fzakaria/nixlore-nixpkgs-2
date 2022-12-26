From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.advantage-air: 0.4.1 -> 0.4.2
Date: Mon, 26 Dec 2022 20:00:37 +0000
Message-ID: <206612.c1365419993@nixpkgs.nixlore.dev>
In-Reply-To: <206612@nixpkgs.nixlore.dev>
References: <206612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206612#issuecomment-1365419993
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if it's just an issue on my machine or not

I can reproduce the issue. We need to wait for the component update in Home Assistant if we don't want to override the version.
