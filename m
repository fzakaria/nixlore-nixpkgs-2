From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] persistent-cache-cpp: init at 1.0.5
Date: Mon, 18 Dec 2023 01:43:43 +0000
Message-ID: <259393.c1859410309@nixpkgs.nixlore.dev>
In-Reply-To: <259393@nixpkgs.nixlore.dev>
References: <259393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259393#issuecomment-1859410309
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, took me some time to get around to this. Bumped to new version, and submitted afew changes upstream which we now `fetchpatch`.

(The `libdir` patching in the pkg-config file should also be upstreamable, but I didn't remember the correct way of approaching that OTTOMH)
