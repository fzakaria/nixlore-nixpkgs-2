From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: revert change to extraMakeWrapperArgs
Date: Sat, 31 Oct 2020 18:26:16 +0000
Message-ID: <102231.r521159519@nixpkgs.nixlore.dev>
In-Reply-To: <102231@nixpkgs.nixlore.dev>
References: <102231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102231#pullrequestreview-521159519
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I haven't been following the wrapper changes specifically, but this restores the current behaviour.

If you think the new approach should be encouraged the example is the manual should also be updated. Along with maybe some kind of warning when the fallback is used.

Reviewed-by: LnL7 <LnL7@users.noreply.github.com>
