From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-conduit: 0.4.0 -> 0.5.0
Date: Wed, 18 Jan 2023 05:05:08 +0000
Message-ID: <211309.c1386494190@nixpkgs.nixlore.dev>
In-Reply-To: <211309@nixpkgs.nixlore.dev>
References: <211309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211309#issuecomment-1386494190
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One more thing - we should also change the module as the service can now run with `Type = "notify";`
