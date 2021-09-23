From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.surepy: 0.7.1 -> 0.7.2
Date: Thu, 23 Sep 2021 21:27:10 +0000
Message-ID: <138049.r762519312@nixpkgs.nixlore.dev>
In-Reply-To: <138049@nixpkgs.nixlore.dev>
References: <138049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138049#pullrequestreview-762519312
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It looks like the homeassistant build failed due to herepy not finding a version of requests that it likes. We should probably fix that in a separate PR at some point. cc @dotlambda

Reviewed-by: samuela <samuela@users.noreply.github.com>
