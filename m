From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asusctl: 4.5.8 -> 4.6.0
Date: Sat, 08 Apr 2023 18:56:11 +0000
Message-ID: <225326.c1500955551@nixpkgs.nixlore.dev>
In-Reply-To: <225326@nixpkgs.nixlore.dev>
References: <225326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225326#issuecomment-1500955551
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really understand the logic behind vendoring the Cargo.locks instead of using them from src, and afaict the manual doesn't speak to this.
