From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-gvm: init at 21.6.0, python3Packages.gvm-tools: init at 21.6.1
Date: Thu, 09 Sep 2021 21:50:18 +0000
Message-ID: <137031.c916462062@nixpkgs.nixlore.dev>
In-Reply-To: <137031@nixpkgs.nixlore.dev>
References: <137031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137031#issuecomment-916462062
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opened https://github.com/greenbone/python-gvm/issues/550

This one looks like it's just an oversight in the test itself, so it should be fine to just skip this test on darwin.
