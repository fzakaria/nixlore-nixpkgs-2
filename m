From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system.autoUpgrade: run when shutting down
Date: Wed, 04 Nov 2020 15:37:43 +0000
Message-ID: <102745.c721805227@nixpkgs.nixlore.dev>
In-Reply-To: <102745@nixpkgs.nixlore.dev>
References: <102745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102745#issuecomment-721805227
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Systemd has: https://www.mankier.com/5/systemd.timer#Options-Persistent and other options which may be worth wrapping a bit for this idea.
