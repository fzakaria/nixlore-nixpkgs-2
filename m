From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] Cinnamon 5.6
Date: Fri, 25 Nov 2022 17:32:25 +0000
Message-ID: <201328.c1327738519@nixpkgs.nixlore.dev>
In-Reply-To: <201328@nixpkgs.nixlore.dev>
References: <201328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201328#issuecomment-1327738519
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, but we could back port the entire PR. I don't use Cinnamon and have no idea how stable 5.6 is, so it's your call.

The main consideration is if it would "break" any behavior from the previous release. Since desktop platforms usually have a very large scope (high likelihood of regressions), I'm apprehensive about backporting.
