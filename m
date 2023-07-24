From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edk2: backport OpenSSL 1.1.1t to the tree
Date: Mon, 24 Jul 2023 00:39:37 +0000
Message-ID: <244727.r1542466384@nixpkgs.nixlore.dev>
In-Reply-To: <244727@nixpkgs.nixlore.dev>
References: <244727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244727#pullrequestreview-1542466384
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Test that broke with the previous PR passed locally and on ofborg (except aarch64-darwin which is still queued)

Change looks reasonable, if a bit janky

Reviewed-by: LunNova <LunNova@users.noreply.github.com>
