From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problem with rtkit daemon
Date: Wed, 19 Jun 2024 09:44:51 +0000
Message-ID: <176800.c2178236597@nixpkgs.nixlore.dev>
In-Reply-To: <176800@nixpkgs.nixlore.dev>
References: <176800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176800#issuecomment-2178236597
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue occurred to me after upgrading from 23.11 to 24.05.  Another, similar machine doesn't exhibit this issue. The major difference between these two machines is that the one with the issue hasn't been rebooted after the upgrade.

Besides spamming the journal the failed rtkit-daemon doesn't seem to have an effect here (using pipewire and no desktop environment.)

_EDIT: after rebooting there isn't an issue anymore._
