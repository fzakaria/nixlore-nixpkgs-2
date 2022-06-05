From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.11] vscode: fix auto encoding detection crashing editor window
Date: Sun, 05 Jun 2022 10:10:24 +0000
Message-ID: <176357.c1146777648@nixpkgs.nixlore.dev>
In-Reply-To: <176357@nixpkgs.nixlore.dev>
References: <176357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176357#issuecomment-1146777648
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build vscodium
@ofborg test vscodium.xorg
@ofborg test vscodium.wayland

/cc https://github.com/NixOS/nixpkgs/issues/152939#issuecomment-1146774054 @dandanua
