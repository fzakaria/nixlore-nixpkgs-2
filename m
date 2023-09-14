From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-{desktop,web}: 1.11.40 -> 1.11.42
Date: Thu, 14 Sep 2023 14:08:36 +0000
Message-ID: <254966.c1719528837@nixpkgs.nixlore.dev>
In-Reply-To: <254966@nixpkgs.nixlore.dev>
References: <254966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254966#issuecomment-1719528837
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Could we take this opportunity to try to upgrade to electron 26 ? It was reported to fix some of the issues I have: https://github.com/vector-im/element-desktop/issues/1026#issuecomment-1719473399

ref. upstream: https://github.com/vector-im/element-desktop/pull/1212 merged before v1.11.42:
https://github.com/vector-im/element-desktop/blob/v1.11.42/yarn.lock#L3394
