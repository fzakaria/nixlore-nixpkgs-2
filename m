From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python310Packages.angr: 9.2.4 -> 9.2.5
Date: Wed, 25 May 2022 14:36:48 +0000
Message-ID: <174423.c1137345459@nixpkgs.nixlore.dev>
In-Reply-To: <174423@nixpkgs.nixlore.dev>
References: <174423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174423#issuecomment-1137345459
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We still can't get rid of the unicorn override???

No, `angr` still wants [1.0.2rc4](ttps://github.com/angr/angr/blob/master/setup.cfg#L26).
