From: "erplsf" <erplsf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia: Add Reverse Prime Sync
Date: Mon, 04 Jul 2022 18:53:48 +0000
Message-ID: <165188.c1174080067@nixpkgs.nixlore.dev>
In-Reply-To: <165188@nixpkgs.nixlore.dev>
References: <165188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165188#issuecomment-1174080067
X-GitHub-Login: erplsf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've switched to the PR's commit and it crashes my X server when I try to use `arandr`/`randr` to change my screen composition from mirror to anything else. Strangely, the `X.0.log` contains no `(EE)` entries. What kind of logs would help here?
