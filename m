From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.natsort: disable timing sensitive test
Date: Tue, 19 Sep 2023 13:36:02 +0000
Message-ID: <255341.c1725570402@nixpkgs.nixlore.dev>
In-Reply-To: <255341@nixpkgs.nixlore.dev>
References: <255341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255341#issuecomment-1725570402
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same, maybe we could disable that in hypothesis but that could also create undesired outcomes outside of our sandbox. I usually catch one or two of those every few weeks.
