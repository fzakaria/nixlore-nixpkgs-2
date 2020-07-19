From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pc-ble-driver: fix Darwin build
Date: Sun, 19 Jul 2020 21:43:59 +0000
Message-ID: <93487.c660714321@nixpkgs.nixlore.dev>
In-Reply-To: <93487@nixpkgs.nixlore.dev>
References: <93487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93487#issuecomment-660714321
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a prerequisite to allow `python3Packages.pc-ble-driver-py` to also build on Darwin, see https://github.com/NixOS/nixpkgs/pull/93490
