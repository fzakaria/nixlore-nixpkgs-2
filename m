From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: Evolution with plugins
Date: Tue, 01 Sep 2020 16:57:33 +0000
Message-ID: <92775.c684999425@nixpkgs.nixlore.dev>
In-Reply-To: <92775@nixpkgs.nixlore.dev>
References: <92775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92775#issuecomment-684999425
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot @symphorien ... I have tried with version 3.36.4 and 3.36.5 for `evolution`, `evolution-data-server` and `evolution-ews` and initially I could not get it working but apparently it needed a reboot.

So I pushed your changes in my branch and rebased to master. We finally have a working prototype for `evolution-with-plugins`.
We may be needing some more tests and code grooming.
