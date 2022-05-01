From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: nginx-http3 test
Date: Sun, 01 May 2022 11:07:02 +0000
Message-ID: <169105.c1114204310@nixpkgs.nixlore.dev>
In-Reply-To: <169105@nixpkgs.nixlore.dev>
References: <169105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169105#issuecomment-1114204310
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we do, should probably still reference it from `curl.passthru.tests` as it does test some curl functionality that likely doesn't get heavily tested otherwise.
