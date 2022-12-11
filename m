From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jellyfin: add dataDir option
Date: Sun, 11 Dec 2022 22:02:20 +0000
Message-ID: <141367.c1345668716@nixpkgs.nixlore.dev>
In-Reply-To: <141367@nixpkgs.nixlore.dev>
References: <141367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141367#issuecomment-1345668716
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked a bit into this, and I think bind mounts is what works best with systemd. But I didn't really find a lot of info...
