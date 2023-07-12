From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.django-cacheops: update, fix build, refactor to run all tests
Date: Wed, 12 Jul 2023 17:36:57 +0000
Message-ID: <243108.r1526873814@nixpkgs.nixlore.dev>
In-Reply-To: <243108@nixpkgs.nixlore.dev>
References: <243108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243108#pullrequestreview-1526873814
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somewhat unhappy with the packaging of `before_after`, but it seems like there's no better way to do (even if we would package unstable, we would need one of the patches).
