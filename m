From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: fix build of build-tools >= 33
Date: Wed, 17 Aug 2022 10:07:55 +0000
Message-ID: <185663.c1217809383@nixpkgs.nixlore.dev>
In-Reply-To: <185663@nixpkgs.nixlore.dev>
References: <185663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185663#issuecomment-1217809383
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 looks like it all built correctly, but the default build tools version wasn't changed, so I don't think this change impacts those derivations.
