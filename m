From: "duckfullstop" <duckfullstop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] znapzend: Arbitrary flags & rootExec flag support
Date: Sat, 20 Nov 2021 06:51:36 +0000
Message-ID: <146732.c974605459@nixpkgs.nixlore.dev>
In-Reply-To: <146732@nixpkgs.nixlore.dev>
References: <146732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146732#issuecomment-974605459
X-GitHub-Login: duckfullstop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(It's worth adding that this also theoretically means that a `znapzend.asUser` flag is possible to run the systemd unit as non-root, but I haven't implemented that in this PR)
