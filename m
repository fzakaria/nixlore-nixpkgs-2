From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq: init at 1.7.0
Date: Sat, 24 Apr 2021 17:49:59 +0000
Message-ID: <119038.c826128956@nixpkgs.nixlore.dev>
In-Reply-To: <119038@nixpkgs.nixlore.dev>
References: <119038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119038#issuecomment-826128956
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri, Apr 23, 2021 at 04:27:15PM -0700, Emmanuel Rosa wrote:
>Does Bisq continue to function properly when constrained to 4G of RAM?
>In a nutshell, is it still possible to trade? Are there any
>side-effects?

I haven't noticed any issues but if we want to be conservative we don't have to worry about it right now. Perhaps we can look into it if we get more complaints about it. At least we've documented a workaround here for now.
