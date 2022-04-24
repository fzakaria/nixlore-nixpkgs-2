From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ttyd: 1.6.1 -> 1.6.3, generate blob from source
Date: Sun, 24 Apr 2022 20:59:43 +0000
Message-ID: <110978.c1107917329@nixpkgs.nixlore.dev>
In-Reply-To: <110978@nixpkgs.nixlore.dev>
References: <110978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110978#issuecomment-1107917329
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heh, I also bumped ttyd a while ago, so the bump could be dropped after a rebase: https://github.com/NixOS/nixpkgs/pull/123135. Didn't see this PR at the time. I also don't really like the large files in nixpkgs, so a :-1: from me on this. I think this would be better suited to be carried as an overlay if you want to do such things, rather than being checked in to nixpkgs.
