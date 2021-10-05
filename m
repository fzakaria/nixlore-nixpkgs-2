From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autosuspend: init at 4.0.0
Date: Tue, 05 Oct 2021 09:01:51 +0000
Message-ID: <140532.c934211258@nixpkgs.nixlore.dev>
In-Reply-To: <140532@nixpkgs.nixlore.dev>
References: <140532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140532#issuecomment-934211258
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't understand why the check fails with `undefined variable 'dateutil'` It builds correctly on my Linux NixOS...

there is a `dateutils` and a `python-dateutil`
