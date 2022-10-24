From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trilium-{desktop,server}: 0.55.1 -> 0.56.1
Date: Mon, 24 Oct 2022 06:23:55 +0000
Message-ID: <197318.c1288478541@nixpkgs.nixlore.dev>
In-Reply-To: <197318@nixpkgs.nixlore.dev>
References: <197318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197318#issuecomment-1288478541
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should the server be upgraded too?

It looks like it is updated, but the commit message does not mention that, I guess I can do a squash merge to address that.

@ofborg build trilium-server trilium-server.passthru.tests
