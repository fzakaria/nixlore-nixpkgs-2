From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jellyfin: NVENC ffmpeg fails when called by jellyfin but works as user
Date: Tue, 12 Oct 2021 10:30:08 +0000
Message-ID: <141298.c940880459@nixpkgs.nixlore.dev>
In-Reply-To: <141298@nixpkgs.nixlore.dev>
References: <141298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141298#issuecomment-940880459
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Presumably due to aggressive `systemd` sandboxing.

ping @nyanloutre @minijackson
