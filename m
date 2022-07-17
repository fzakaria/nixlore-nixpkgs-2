From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.plantuml: init at 0.3.0
Date: Sun, 17 Jul 2022 05:11:45 +0000
Message-ID: <179334.c1186403253@nixpkgs.nixlore.dev>
In-Reply-To: <179334@nixpkgs.nixlore.dev>
References: <179334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179334#issuecomment-1186403253
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of `plantumlBinary` you just pass `pkgs`. See the second example in https://nixos.org/manual/nixpkgs/stable/#handling-dependencies
