From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zwave-js: module init, zwave-js-server: init at 1.33.0
Date: Sun, 14 May 2023 12:30:51 +0000
Message-ID: <230380.c1546889295@nixpkgs.nixlore.dev>
In-Reply-To: <230380@nixpkgs.nixlore.dev>
References: <230380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230380#issuecomment-1546889295
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Almost ready for review, I just need to work out a clean way to get a dummy serial port for testing.

Done (turns out zwave-js-server has a built-in `--mock-driver` option).
