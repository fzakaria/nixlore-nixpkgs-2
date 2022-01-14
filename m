From: "ankhers" <ankhers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CockroachDB: 20.1.8 -> {20.2.18, 21.1.13, 21.2.4}
Date: Fri, 14 Jan 2022 18:47:33 +0000
Message-ID: <152626.c1013371005@nixpkgs.nixlore.dev>
In-Reply-To: <152626@nixpkgs.nixlore.dev>
References: <152626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152626#issuecomment-1013371005
X-GitHub-Login: ankhers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to skip the tests for now. We can get them fixed up in another PR.

Now my biggest hurdle is that I actually need 21.2 for the application I am building to test cockroach. I would love to be able to get it working for this PR if possible. Would you or anyone else have any insights on how to potentially get it working? I'm going to push the code up again in order to get it into this PR. I believe the error changed slightly as the version bumped from 21.2.3 to 21.2.4.
