From: "jappeace" <jappeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.cut-the-crap: use ffmpeg instead of ffmpeg_3
Date: Mon, 17 May 2021 14:31:35 +0000
Message-ID: <123350.c842374137@nixpkgs.nixlore.dev>
In-Reply-To: <123350@nixpkgs.nixlore.dev>
References: <123350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123350#issuecomment-842374137
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ffmpeg isn't used for building at all, but the cli api is stable so this shouldn't cause any issues.
