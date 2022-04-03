From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian: Fix meta
Date: Sun, 03 Apr 2022 20:22:34 +0000
Message-ID: <166924.r929717631@nixpkgs.nixlore.dev>
In-Reply-To: <166924@nixpkgs.nixlore.dev>
References: <166924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166924#pullrequestreview-929717631
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. The only thing I'd consider is scoping `appname` to the darwin part, as it's only used there.

Reviewed-by: zaninime <zaninime@users.noreply.github.com>
