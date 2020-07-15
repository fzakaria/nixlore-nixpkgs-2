From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: pin PyChromecast
Date: Wed, 15 Jul 2020 19:23:29 +0000
Message-ID: <93184.r449262101@nixpkgs.nixlore.dev>
In-Reply-To: <93184@nixpkgs.nixlore.dev>
References: <93184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93184#pullrequestreview-449262101
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Breaking due to API changes in PyChromecast 7.0.

> BREAKING CHANGE Track services based on UUID instead of mDNS service name (#380) @emontnemery

https://github.com/home-assistant-libs/pychromecast/releases/tag/7.0.0

Reviewed-by: mweinelt <mweinelt@users.noreply.github.com>
