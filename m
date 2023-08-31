From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sudo-rs: init at 0.2.0
Date: Thu, 31 Aug 2023 09:47:46 +0000
Message-ID: <252418.c1700718738@nixpkgs.nixlore.dev>
In-Reply-To: <252418@nixpkgs.nixlore.dev>
References: <252418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252418#issuecomment-1700718738
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Options like [`security.doas`] should be added too right?

You mentioned as much before, and my answer is the same (and in this PR's description too) : this will be in a followup PR.

PS: and as @R-VdP mentioned, we will most-likely adapt the current `sudo` module to make this more of a drop-in replacement.
