From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg22: fix reproducibility issue by applying a debian patch
Date: Mon, 27 Jul 2020 13:11:41 +0000
Message-ID: <93937.c664387163@nixpkgs.nixlore.dev>
In-Reply-To: <93937@nixpkgs.nixlore.dev>
References: <93937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93937#issuecomment-664387163
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's use the `SOURCE_DATE_EPOCH` approach instead (https://github.com/NixOS/nixpkgs/pull/93976)
