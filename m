From: "talw" <talw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5-mozc: Build and install `mozc_emacs_helper`
Date: Thu, 08 Feb 2024 22:54:42 +0000
Message-ID: <216425.c1935061101@nixpkgs.nixlore.dev>
In-Reply-To: <216425@nixpkgs.nixlore.dev>
References: <216425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216425#issuecomment-1935061101
X-GitHub-Login: talw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a will to review this if I update it to work on latest nixpkgs?

Perhaps if I add a separate `outPath` so that people who are not interested in `mozc_emacs_helper` will not get it? (although that will break uniformity with `ibus`)
