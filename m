From: "taketwo" <taketwo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ripgrep: PCRE2 is not available in this build of ripgrep
Date: Sat, 11 Jul 2020 12:52:27 +0000
Message-ID: <91928.c657058469@nixpkgs.nixlore.dev>
In-Reply-To: <91928@nixpkgs.nixlore.dev>
References: <91928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91928#issuecomment-657058469
X-GitHub-Login: taketwo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zowoq I've noticed that the PR that you referenced was merged 9 days ago. However, the current version of `ripgrep` still does not have PCRE2. Do you know what are the steps that we need to take to make sure that `nix-env -i ripgrep` yields a PCRE2-enabled version?
