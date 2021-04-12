From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z88dk: 2.0 -> 2.1
Date: Mon, 12 Apr 2021 18:05:38 +0000
Message-ID: <119240.r633827271@nixpkgs.nixlore.dev>
In-Reply-To: <119240@nixpkgs.nixlore.dev>
References: <119240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119240#pullrequestreview-633827271
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

installPhase is trying to put something into ``/usr``.
