From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Eventual near-hangs with transparent hugepages
Date: Sun, 29 Jan 2023 10:51:04 +0000
Message-ID: <211548.c1407628621@nixpkgs.nixlore.dev>
In-Reply-To: <211548@nixpkgs.nixlore.dev>
References: <211548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211548#issuecomment-1407628621
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the reproducer. I'll try a bisect. Kernel bugzilla seems to be mostly useless for this kind of bug.
