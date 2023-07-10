From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.05] bup: 0.32 -> 0.33.2
Date: Mon, 10 Jul 2023 11:18:21 +0000
Message-ID: <242264.c1628741243@nixpkgs.nixlore.dev>
In-Reply-To: <242264@nixpkgs.nixlore.dev>
References: <242264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242264#issuecomment-1628741243
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please wait at least until the regular patch hits unstable before you backport unless it's a very critical patch. This helps prevent backporting breakages which are a much worse fate than not being at the beeding edge on the *stable* channel.
