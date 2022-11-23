From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: add libglvnd and fix electron flags
Date: Wed, 23 Nov 2022 06:06:48 +0000
Message-ID: <202352.r1191094095@nixpkgs.nixlore.dev>
In-Reply-To: <202352@nixpkgs.nixlore.dev>
References: <202352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202352#pullrequestreview-1191094095
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Unfortunately I do not currently have a Wayland setup, so I cannot (and have not) personally tested this to see if this actually fixes that issue. However, the code changes look good to me, and it runs properly under X11. I also didn't see any `cannot open shared object file` errors.

Reviewed-by: Infinidoge <Infinidoge@users.noreply.github.com>
