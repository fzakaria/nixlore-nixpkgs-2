From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cargo-llvm-cov: fix tests, mark broken as needed
Date: Wed, 10 May 2023 14:37:29 +0000
Message-ID: <197478.c1542320559@nixpkgs.nixlore.dev>
In-Reply-To: <197478@nixpkgs.nixlore.dev>
References: <197478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197478#issuecomment-1542320559
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wanna bisect to see what fixed it? I suspect one of the recent Cargo configuration changes, but I'm curious, especially so we know if we can expect these to pass in the future or not :)
