From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] craftos-pc: 2.6.6 -> 2.7.3
Date: Tue, 24 Jan 2023 21:32:37 +0000
Message-ID: <208549.c1402705737@nixpkgs.nixlore.dev>
In-Reply-To: <208549@nixpkgs.nixlore.dev>
References: <208549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208549#issuecomment-1402705737
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


And I have to add that current `master` builds via binfmt. So something breaks by this PR.

I will still approve this PR, and ask the person who merges to carefully consider this fact.

I can't find an official statement whether `aarch64-linux` was supported by upstream…
