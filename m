From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: fix build
Date: Sun, 04 Jun 2023 23:04:19 +0000
Message-ID: <235822.c1575765279@nixpkgs.nixlore.dev>
In-Reply-To: <235822@nixpkgs.nixlore.dev>
References: <235822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235822#issuecomment-1575765279
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The package is set as broken, shouldn't that flag be removed now?

It is only marked as broken Darwin, which I assume is still broken. The issue I am fixing is for Linux systems.
