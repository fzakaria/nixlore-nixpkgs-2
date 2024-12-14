From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jellyfin: NVENC ffmpeg fails when called by jellyfin but works as user
Date: Sat, 14 Dec 2024 12:30:37 +0000
Message-ID: <141298.c2543088212@nixpkgs.nixlore.dev>
In-Reply-To: <141298@nixpkgs.nixlore.dev>
References: <141298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141298#issuecomment-2543088212
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm glad it worked out for you. I think we should close this issue for now - it's been 3 years, the root cause of device permissions / excessive hardening seems to have been solved, further issues with NVENC should be discussed separately.
