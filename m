From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] burpsuite-pro: init at 2022.3.4
Date: Thu, 02 Mar 2023 17:22:56 +0000
Message-ID: <168414.c1452239646@nixpkgs.nixlore.dev>
In-Reply-To: <168414@nixpkgs.nixlore.dev>
References: <168414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168414#issuecomment-1452239646
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for barging in here, but was this `burpsuite-pro` package tested under Wayland ?

I'm just running into an issue with burpsuite version `2023-1.2` from unstable Nixpkgs and I was wondering if this package was tested to run under Wayland properly or not.

And actually, I just saw that there was an update to burpsuite (2021.12.1 -> 2022.03.04) but this whole PR went stale before it got merged upstream ?

I suppose it would be best to do 2 PRs (one for updating burpsuite in stable if it is possible) and one more for merging `burpsuite-pro`

@madonius are you still interested on working on this PR ?
