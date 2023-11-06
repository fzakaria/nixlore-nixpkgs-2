From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc: fix c++ headers when same triplet cross compiling
Date: Mon, 06 Nov 2023 03:37:42 +0000
Message-ID: <240435.c1794035009@nixpkgs.nixlore.dev>
In-Reply-To: <240435@nixpkgs.nixlore.dev>
References: <240435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240435#issuecomment-1794035009
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also there is a test case for this now in `tests.cross.sanity`:

- https://github.com/NixOS/nixpkgs/pull/264992

It's commented out now, but once it passes I will uncomment it.  So when this gets fixed it will stay fixed.

Thank you again for your patience.
