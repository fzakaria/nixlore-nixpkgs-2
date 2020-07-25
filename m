From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ostree: 2020.3 -> 2020.4
Date: Sat, 25 Jul 2020 08:02:27 +0000
Message-ID: <93745.c663825800@nixpkgs.nixlore.dev>
In-Reply-To: <93745@nixpkgs.nixlore.dev>
References: <93745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93745#issuecomment-663825800
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes look mostly okay but libsodium dependency was introduced for ed25519 support.
