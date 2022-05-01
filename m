From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl: use pkgs.zlib instead of bundled zlib
Date: Sun, 01 May 2022 09:21:27 +0000
Message-ID: <167084.c1114182279@nixpkgs.nixlore.dev>
In-Reply-To: <167084@nixpkgs.nixlore.dev>
References: <167084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167084#issuecomment-1114182279
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to have broken pkgsStatic.perl.  That's on me for not testing this at the time.  I haven't looked into why it broke yet.
