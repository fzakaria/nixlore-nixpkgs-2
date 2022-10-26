From: "DGollings" <DGollings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: fix firefox
Date: Wed, 26 Oct 2022 12:13:24 +0000
Message-ID: <197899.c1291941093@nixpkgs.nixlore.dev>
In-Reply-To: <197899@nixpkgs.nixlore.dev>
References: <197899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197899#issuecomment-1291941093
X-GitHub-Login: DGollings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opened this PR as requested by @SuperSandro2000, this fixes the currently broken firefox binary. But be warned, I have a very basic understanding of Nix, feedback welcome

EDIT: I'm also not entirely sure why it fixes Firefox, I think the Playwright maintainers run some patches in order to enable remote control
