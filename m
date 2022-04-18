From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] sdrangel: 6.18.1 -> 6.20.3
Date: Mon, 18 Apr 2022 16:20:07 +0000
Message-ID: <169078.c1101538630@nixpkgs.nixlore.dev>
In-Reply-To: <169078@nixpkgs.nixlore.dev>
References: <169078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169078#issuecomment-1101538630
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lxwntr Thanks a lot, that all looks pretty good to me.

However, all the new derivations should probably have defined maintainers; you could set yourself as maintainer, and/or ask @Alkeryn whether they'd want to share maintainership of those dependencies, since sdrangel depends on them.
