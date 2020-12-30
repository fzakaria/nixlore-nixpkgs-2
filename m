From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] credhub-cli: fix build under go1.15
Date: Wed, 30 Dec 2020 20:52:25 +0000
Message-ID: <107940.c752754723@nixpkgs.nixlore.dev>
In-Reply-To: <107940@nixpkgs.nixlore.dev>
References: <107940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107940#issuecomment-752754723
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tests fail due to sandbox.

Was this not fixed by `__darwinAllowLocalNetworking`?
