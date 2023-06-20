From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: add version test
Date: Tue, 20 Jun 2023 10:15:22 +0000
Message-ID: <238722.c1598501536@nixpkgs.nixlore.dev>
In-Reply-To: <238722@nixpkgs.nixlore.dev>
References: <238722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238722#issuecomment-1598501536
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can test your test via `nix-build -A hugo.passthru.tests` locally fyi
