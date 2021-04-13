From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: Backport webroot fixes
Date: Tue, 13 Apr 2021 22:10:08 +0000
Message-ID: <118320.c819085910@nixpkgs.nixlore.dev>
In-Reply-To: <118320@nixpkgs.nixlore.dev>
References: <118320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118320#issuecomment-819085910
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I asked some people to give this a test in #115976 but regardless there would be no reason I can think of that this would have a different effect on 20.09 as it does on master. I have a lot of confidence in the test suite at this point too. Historically though someone does end up finding a new issue every time a change is made to security.acme, so I'll likely end up eating my words 🙄 😛
