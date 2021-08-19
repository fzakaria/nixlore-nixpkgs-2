From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks: compress-man-pages.sh: Do not attempt to compress .xz files
Date: Thu, 19 Aug 2021 21:47:09 +0000
Message-ID: <134881.c902270394@nixpkgs.nixlore.dev>
In-Reply-To: <134881@nixpkgs.nixlore.dev>
References: <134881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134881#issuecomment-902270394
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building _sysstat_ (with all dependencies) with this change and it works as intended and fixes #134805.
