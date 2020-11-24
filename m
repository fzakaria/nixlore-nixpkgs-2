From: "braunse" <braunse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] batik: 1.6 -> 1.13
Date: Tue, 24 Nov 2020 17:52:58 +0000
Message-ID: <103838.c733139208@nixpkgs.nixlore.dev>
In-Reply-To: <103838@nixpkgs.nixlore.dev>
References: <103838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103838#issuecomment-733139208
X-GitHub-Login: braunse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As @delroth please replace the builder script with an install phase.
> /status awaiting_changes

I removed the builder script and replaced by a trivial installPhase.
