From: "ChrisPattison" <ChrisPattison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.galois: init at 0.0.32
Date: Wed, 10 Aug 2022 21:43:00 +0000
Message-ID: <185879.c1211310452@nixpkgs.nixlore.dev>
In-Reply-To: <185879@nixpkgs.nixlore.dev>
References: <185879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185879#issuecomment-1211310452
X-GitHub-Login: ChrisPattison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They take about 10 minutes on my Icelake macbook. As far as I am aware, they are single threaded. Would you recommend pytest-xdist? I guess it runs the tests in parallel?
