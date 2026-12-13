From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {cosmic-bg,cosmic-viewer}: Include nasm only when targeting x86 arch
Date: Sun, 13 Dec 2026 13:19:15 +0000
Message-ID: <595807.c7673020826@nixpkgs.nixlore.dev>
In-Reply-To: <595807@nixpkgs.nixlore.dev>
References: <595807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595807#issuecomment-7673020826
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe, but since the upstream .deb package depends on it, it probably needs it, so it is probably a good idea to add it

I looked at the dependency history. I think it was a dependency needed before the first version they tagged.
