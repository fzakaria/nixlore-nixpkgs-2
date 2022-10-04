From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove end-of-life spidermonkey versions (78, 91, 102, 115, 128, 140)
Date: Tue, 04 Oct 2022 14:10:25 +0000
Message-ID: <157874.c1267068533@nixpkgs.nixlore.dev>
In-Reply-To: <157874@nixpkgs.nixlore.dev>
References: <157874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157874#issuecomment-1267068533
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not possible for 0ad unfortunately. The versions of spidermonkey have to match between clients, and we can't rely on other clients using the same version. AFAIK there are also no patches written yet for compatibility with 102.
