From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vivaldi: Fix X11 video / Vulkan hardware acceleration
Date: Fri, 24 Mar 2023 13:12:07 +0000
Message-ID: <222718.c1482776039@nixpkgs.nixlore.dev>
In-Reply-To: <222718@nixpkgs.nixlore.dev>
References: <222718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222718#issuecomment-1482776039
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just discovered that fontconfig was also broken, so I added a commit fixing that, too.
