From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos 23.05 builds but won't boot
Date: Thu, 10 Aug 2023 12:27:30 +0000
Message-ID: <248293.c1673124382@nixpkgs.nixlore.dev>
In-Reply-To: <248293@nixpkgs.nixlore.dev>
References: <248293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248293#issuecomment-1673124382
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In 2021 I closed a similar issue https://github.com/NixOS/nixpkgs/issues/141801
Maybe the `systemd.../bin/plymouth` is just a red herring because it'll get run when the emergency service is ran?
