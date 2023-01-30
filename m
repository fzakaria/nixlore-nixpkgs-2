From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imv: 4.3.1 -> 4.4.0
Date: Mon, 30 Jan 2023 06:01:00 +0000
Message-ID: <212702.c1408039993@nixpkgs.nixlore.dev>
In-Reply-To: <212702@nixpkgs.nixlore.dev>
References: <212702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212702#issuecomment-1408039993
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's still broken for another reason: can you add a `meta.badPlatforms = platforms.darwin`?
