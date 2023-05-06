From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rome: init at 12.1.0
Date: Sat, 06 May 2023 21:48:52 +0000
Message-ID: <205414.c1537229155@nixpkgs.nixlore.dev>
In-Reply-To: <205414@nixpkgs.nixlore.dev>
References: <205414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205414#issuecomment-1537229155
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, the x86_64-darwin build is timing out again, but the check is neutral? Is that expected behavior?
Perhaps someone with a Mac could test this locally.

Otherwise we could just mark it as broken on darwin for now.
