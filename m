From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: fix for python 3.11
Date: Mon, 17 Jul 2023 16:32:46 +0000
Message-ID: <242877.r1533198310@nixpkgs.nixlore.dev>
In-Reply-To: <242877@nixpkgs.nixlore.dev>
References: <242877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242877#pullrequestreview-1533198310
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, thank you!

Note that the rebuild count has gone down, but only because this is targeting staging and https://github.com/NixOS/nixpkgs/pull/240604 was committed to staging recently.

Reviewed-by: tjni <tjni@users.noreply.github.com>
