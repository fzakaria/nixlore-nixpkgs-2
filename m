From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.kneed: init at 0.8.3
Date: Mon, 15 May 2023 22:57:33 +0000
Message-ID: <232086.r1427473383@nixpkgs.nixlore.dev>
In-Reply-To: <232086@nixpkgs.nixlore.dev>
References: <232086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232086#pullrequestreview-1427473383
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your other pr #232080 will probably get merged first, so as soon as it's merged you should rebase this pr and remove your maintainer init because defining it twice will lead to build errors.
