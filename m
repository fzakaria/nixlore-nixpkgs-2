From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] swift: 5.7.3 -> 5.8
Date: Tue, 02 May 2023 16:55:05 +0000
Message-ID: <225197.c1531819299@nixpkgs.nixlore.dev>
In-Reply-To: <225197@nixpkgs.nixlore.dev>
References: <225197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225197#issuecomment-1531819299
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well done !
This fixes the build of `swiftpm` and thus `sourcekit-lsp` which are both broken on master.
