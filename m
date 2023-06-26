From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] saga: misc improvements
Date: Mon, 26 Jun 2023 06:34:34 +0000
Message-ID: <239788.c1606743071@nixpkgs.nixlore.dev>
In-Reply-To: <239788@nixpkgs.nixlore.dev>
References: <239788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239788#issuecomment-1606743071
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is `wrapQtAppsHook` needed since `libsForQt5.callPackage` is no longer used?

No, saga is not a Qt app, it just uses dxflib from qt5-packages.
