From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana: loosen systemd syscall sandboxing
Date: Tue, 06 Sep 2022 08:35:46 +0000
Message-ID: <189934.r1097171728@nixpkgs.nixlore.dev>
In-Reply-To: <189934@nixpkgs.nixlore.dev>
References: <189934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189934#pullrequestreview-1097171728
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM!
For your information, the Debian package no longer restricts syscalls (https://github.com/grafana/grafana/blob/main/packaging/deb/systemd/grafana-server.service).

Reviewed-by: erdnaxe <erdnaxe@users.noreply.github.com>
