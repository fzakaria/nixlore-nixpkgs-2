From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add derivation for firefox-bin on macOS
Date: Thu, 27 Jul 2023 10:21:42 +0000
Message-ID: <194908.c1653329610@nixpkgs.nixlore.dev>
In-Reply-To: <194908@nixpkgs.nixlore.dev>
References: <194908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194908#issuecomment-1653329610
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tjni @Atemu I intentionally chose to keep the files together as `firefox-bin` on macOS should stay quite simple as it'll just be a derivation that extracts a DMG and to avoid #227449
