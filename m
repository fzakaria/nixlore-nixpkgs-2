From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.80.0 -> 1.80.1
Date: Sat, 15 Jul 2023 03:31:13 +0000
Message-ID: <243500.c1636642197@nixpkgs.nixlore.dev>
In-Reply-To: <243500@nixpkgs.nixlore.dev>
References: <243500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243500#issuecomment-1636642197
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Changes](https://github.com/microsoft/vscode/compare/1.80.0...1.80.1) look okay.

@Enzime Mind take a look at the vscode-remote-ssh test? I think they keep [timing out](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.vscode-remote-ssh.x86_64-linux) for a while.
