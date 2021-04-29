From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.denonavr: 0.9.10 -> 0.10.6
Date: Thu, 29 Apr 2021 12:50:48 +0000
Message-ID: <121153.c829211107@nixpkgs.nixlore.dev>
In-Reply-To: <121153@nixpkgs.nixlore.dev>
References: <121153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121153#issuecomment-829211107
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check if you can enable the tests. The package bump was https://github.com/home-assistant/core/pull/47920 and came with a bunch of code changes moving the component to async.
