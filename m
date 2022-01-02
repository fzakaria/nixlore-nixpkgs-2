From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notejot: 3.2.0 -> 3.3.3 (tagged 3.4.9)
Date: Sun, 02 Jan 2022 02:08:00 +0000
Message-ID: <153022.c1003651910@nixpkgs.nixlore.dev>
In-Reply-To: <153022@nixpkgs.nixlore.dev>
References: <153022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153022#issuecomment-1003651910
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/lainsce/notejot/compare/3.2.0...3.4.9

The diff is too large but I think there is nothing we need to do from our side.

Just a note for myself that the next notejot release requires meson 0.59 or later and `build-aux/post_install.py` has been dropped so we cannot wait for r-ryantm :)
