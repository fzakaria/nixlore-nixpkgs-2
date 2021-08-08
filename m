From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nexus: add jvm package option
Date: Sun, 08 Aug 2021 16:49:14 +0000
Message-ID: <133092.c894824303@nixpkgs.nixlore.dev>
In-Reply-To: <133092@nixpkgs.nixlore.dev>
References: <133092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133092#issuecomment-894824303
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @TomatoCream, thank you for making this PR.

I'm surprised to see that [`nixosTests.nexus`](https://github.com/NixOS/nixpkgs/blob/8284fc30c84ea47e63209d1a892aca1dfcd6bdf3/nixos/tests/nexus.nix) doesn't catch this problem. It is quite a simple test. How can it be improved to detect configuration problems like this in the future?

Could you please configure your `git` with your (user)name and an email address that you've added to your GitHub personal email settings? Otherwise, the GitHub UI won't show your commits properly.
