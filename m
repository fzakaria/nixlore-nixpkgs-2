From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: 2.8.2 -> 2.8.4
Date: Mon, 24 Aug 2020 18:19:07 +0000
Message-ID: <96033.c679287750@nixpkgs.nixlore.dev>
In-Reply-To: <96033@nixpkgs.nixlore.dev>
References: <96033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96033#issuecomment-679287750
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made an issue with the tests #96197 . They aren't specific to buildbot, but rather all nixosTests are broken right now. I commented out the offending lines and was able to run the tests though.
