From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.maxminddb: fix build on Darwin
Date: Mon, 17 Jul 2023 22:27:08 +0000
Message-ID: <244063.c1638973132@nixpkgs.nixlore.dev>
In-Reply-To: <244063@nixpkgs.nixlore.dev>
References: <244063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244063#issuecomment-1638973132
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also have pytest-ansible failures, which look to be due to trying to connect to localhost and failing.
