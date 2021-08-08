From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: Proton games don't start anymore
Date: Sun, 08 Aug 2021 09:54:55 +0000
Message-ID: <130699.c894772293@nixpkgs.nixlore.dev>
In-Reply-To: <130699@nixpkgs.nixlore.dev>
References: <130699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130699#issuecomment-894772293
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if you believe the Steam Runtime might have regressed, please report a separate bug with full details (including logs and version numbers) to <https://github.com/ValveSoftware/steam-runtime/>.

https://steamdb.info/app/1391110/depots/ says the default and `previous_release` branches last changed 20 days ago, and the `client_beta` last changed 16 days ago, so this seems more likely to be triggered by a change somewhere else.
