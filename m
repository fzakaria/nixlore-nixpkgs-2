From: "wq9578" <wq9578@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KeePassXC: Touch ID and Apple Watch unlock support on macOS doesn't work
Date: Sat, 02 May 2026 10:52:01 +0000
Message-ID: <241103.c4363628932@nixpkgs.nixlore.dev>
In-Reply-To: <241103@nixpkgs.nixlore.dev>
References: <241103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241103#issuecomment-4363628932
X-GitHub-Login: wq9578
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still doesn't work with the Nix package version (only entering a password is offered), while the download version from https://keepassxc.org/download/#macos supports Touch ID flawlessly, once the database is opened and then locked, but not closed.
In both cases it is `KeePassXC - Version 2.7.12`.
