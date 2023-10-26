From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] c2FmZQ: init at 0.4.8
Date: Thu, 26 Oct 2023 10:32:24 +0000
Message-ID: <258558.c1780852605@nixpkgs.nixlore.dev>
In-Reply-To: <258558@nixpkgs.nixlore.dev>
References: <258558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258558#issuecomment-1780852605
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 9hp71n helpfully pointed out on matrix that these paths have uppercase letters in them

But that doesn't work correctly with `by-name` packages, no? Or do I have to replace all instances of `c2FmZQ` with `c2fmzq` (including package and module names)?
