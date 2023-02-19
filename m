From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wezterm: fix build against rust 1.67, remove outdated checkFlags
Date: Sun, 19 Feb 2023 13:47:01 +0000
Message-ID: <216973.r1304678936@nixpkgs.nixlore.dev>
In-Reply-To: <216973@nixpkgs.nixlore.dev>
References: <216973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216973#pullrequestreview-1304678936
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

If we're keeping the `passthru.tests` change, can you switch it's commit message to mention the attribute it touches? (`rustc`, not `rust`.)

Thanks!
