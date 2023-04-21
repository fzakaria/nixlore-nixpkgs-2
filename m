From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: 1.21.0 -> 1.22.0
Date: Fri, 21 Apr 2023 15:26:00 +0000
Message-ID: <226283.c1517998473@nixpkgs.nixlore.dev>
In-Reply-To: <226283@nixpkgs.nixlore.dev>
References: <226283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226283#issuecomment-1517998473
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is actually a firefox bug that is triggered by stricter protocol checks triggered by the mesa/nvidia driver.

It came up in #226539 and [will be fixed in firefox 113 (and maybe 112)](https://bugzilla.mozilla.org/show_bug.cgi?id=1826583)
