From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pjsip: add darwin support
Date: Sun, 19 Mar 2023 19:55:10 +0000
Message-ID: <220884.c1475380367@nixpkgs.nixlore.dev>
In-Reply-To: <220884@nixpkgs.nixlore.dev>
References: <220884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220884#issuecomment-1475380367
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Thanks a lot for the review! Especially darwin's callPackage worked great :+1: I just couldn't remove the preConfigure.

I have tested the changes on x86_64-linux and x86_64-darwin.
