From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_lemmy-{server,ui}_0.18.2_=E2=86=92_0.18.3?=
Date: Thu, 03 Aug 2023 12:39:29 +0000
Message-ID: <246620.c1663911547@nixpkgs.nixlore.dev>
In-Reply-To: <246620@nixpkgs.nixlore.dev>
References: <246620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246620#issuecomment-1663911547
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Its not a glitch.
Lemmy is a little more complicated than the normal package, so it has a custom update script that needs to be run (which i referenced in the previous comment).
A normal update will not work when there actually is a new version.
