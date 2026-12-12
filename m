From: "quentinmit" <quentinmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] home-assistant: 2026.12.1 -> 2026.12.2
Date: Sat, 12 Dec 2026 23:39:37 +0000
Message-ID: <600547.c7662150086@nixpkgs.nixlore.dev>
In-Reply-To: <600547@nixpkgs.nixlore.dev>
References: <600547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600547#issuecomment-7662150086
X-GitHub-Login: quentinmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why does this PR add `meteorjson` and `meteorjson-orjson` alongside the original `orjson` package? Shouldn't they replace `orjson` (especially the latter)?
