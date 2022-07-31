From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos: add mysql/mariadb user authentication module
Date: Sun, 31 Jul 2022 10:37:43 +0000
Message-ID: <183717.r1056546280@nixpkgs.nixlore.dev>
In-Reply-To: <183717@nixpkgs.nixlore.dev>
References: <183717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183717#pullrequestreview-1056546280
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All in all nice, LGTM! Just a few minor questions.

Also, considering that this is a big thing and I'd rather not see any regressions in here in the future, do you think you could add a VM test to it? There are plenty of examples in `nixos/tests` on how to do that. In my experience it's a little bit hard to get used to writing those, so just ask if you need assistance :)
