From: "nehbit" <nehbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aether: init at 2.0.0-dev.15
Date: Fri, 27 Aug 2021 18:14:10 +0000
Message-ID: <130105.c907384764@nixpkgs.nixlore.dev>
In-Reply-To: <130105@nixpkgs.nixlore.dev>
References: <130105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130105#issuecomment-907384764
X-GitHub-Login: nehbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last commit is from July 21, 2021, I doubt that counts as abandonware, it's clearly being tended to. On the other hand, it is true right now focused on the web version because we've just released it.

If you are going to build it from source, I would recommend you to wait until we cut the dev16, which should happen in a week or two. We're fixing a low-level CVE where a local user can attack its own app and that will be the main release.
