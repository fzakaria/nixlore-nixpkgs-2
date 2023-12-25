From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neothesia: init at unstable-2024-07-21
Date: Mon, 25 Dec 2023 11:56:55 +0000
Message-ID: <256882.c1868950502@nixpkgs.nixlore.dev>
In-Reply-To: <256882@nixpkgs.nixlore.dev>
References: <256882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256882#issuecomment-1868950502
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, neothesia has the new cosmic-text version now but it still crashes for me. Even tried it on Xorg and found that libxkbcommon was missing there so I added that.
