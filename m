From: "janvotava" <janvotava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] timoni: init at 0.10.0
Date: Thu, 20 Jul 2023 10:19:18 +0000
Message-ID: <244441.c1643659836@nixpkgs.nixlore.dev>
In-Reply-To: <244441@nixpkgs.nixlore.dev>
References: <244441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244441#issuecomment-1643659836
X-GitHub-Login: janvotava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @janvotava do we set the version when we build the binary? We do this upstream like so https://github.com/stefanprodan/timoni/blob/main/.goreleaser.yml#L9

Nope, will fix that.

```
timoni version 0.0.0-dev.0
