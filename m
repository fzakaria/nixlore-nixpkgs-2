From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minimal-bootstrap.live-bootstrap: add helper for fetching useful files
Date: Sat, 27 May 2023 17:43:54 +0000
Message-ID: <234468.c1565612860@nixpkgs.nixlore.dev>
In-Reply-To: <234468@nixpkgs.nixlore.dev>
References: <234468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234468#issuecomment-1565612860
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those patches weren't necessary as we can now let ./configure sort most of it out. Shouldn't need to pull in makefiles from live-bootstrap from here on out!
