From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] undistract-me: init at unstable-2020-08-09
Date: Mon, 03 May 2021 09:41:39 +0000
Message-ID: <120800.c831146863@nixpkgs.nixlore.dev>
In-Reply-To: <120800@nixpkgs.nixlore.dev>
References: <120800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120800#issuecomment-831146863
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting! I'm not sure if the existing bash module is the right place for this - it might make more sense for this to be a separate module which then adds to promptInit.

@mweinelt Any thoughts? :P
