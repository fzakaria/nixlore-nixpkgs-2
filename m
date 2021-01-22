From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.IOAsync: 0.77 -> 0.78
Date: Fri, 22 Jan 2021 07:17:11 +0000
Message-ID: <110440.c765189244@nixpkgs.nixlore.dev>
In-Reply-To: <110440@nixpkgs.nixlore.dev>
References: <110440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110440#issuecomment-765189244
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stigtsp yep, I only made this NetAsyncPing change as it now fails unlike before, indeed better to still keep some basic tests in and just disable/change network tests.  Let me spin that off into a separate PR :muscle:
