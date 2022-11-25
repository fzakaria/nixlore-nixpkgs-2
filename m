From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eventstore: 22.6.0 -> 22.10.0
Date: Fri, 25 Nov 2022 16:55:19 +0000
Message-ID: <202571.r1194653174@nixpkgs.nixlore.dev>
In-Reply-To: <202571@nixpkgs.nixlore.dev>
References: <202571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202571#pullrequestreview-1194653174
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you fix the tests that want to connect to the internet on darwin? Maybe we can just disable them. See ofborg logs for details.
