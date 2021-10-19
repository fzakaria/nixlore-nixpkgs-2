From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: FB_SIMPLE
Date: Tue, 19 Oct 2021 18:29:15 +0000
Message-ID: <142015.c946994694@nixpkgs.nixlore.dev>
In-Reply-To: <142015@nixpkgs.nixlore.dev>
References: <142015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142015#issuecomment-946994694
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jkarlson that's kind of what I'm suggesting here.

Whatever change is going to happen to support `DRM_SIMPLEDRM` can happen whenever.

The change I proposed in my last comment is to use `FB_SIMPLE=y` to keep the current status quo behaviour.
