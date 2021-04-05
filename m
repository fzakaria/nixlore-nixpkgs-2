From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nats-python: init at 0.8.0, python3Packages.asyncio-nats-client: init at 0.11.4
Date: Mon, 05 Apr 2021 18:55:00 +0000
Message-ID: <118584.c813575299@nixpkgs.nixlore.dev>
In-Reply-To: <118584@nixpkgs.nixlore.dev>
References: <118584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118584#issuecomment-813575299
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even with `__darwinAllowLocalNetworking=true` `asyncio-nats-client`'s tests fail on macos 10.14: https://gist.github.com/risicle/6bdd4b685c3289cafa7d1b84c06fd6b6
