From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaufkauflist: init at 1.0.0
Date: Sun, 08 Jan 2023 15:12:31 +0000
Message-ID: <208964.c1374858960@nixpkgs.nixlore.dev>
In-Reply-To: <208964@nixpkgs.nixlore.dev>
References: <208964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208964#issuecomment-1374858960
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I hope this is now fixed by me using npm's dependency overrides which also doesn't need `--force`. I only overrode esbuild form vite this time instead of upping vite to the next major version.
