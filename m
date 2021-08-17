From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beam-modules: fix phase deprecation
Date: Tue, 17 Aug 2021 09:37:13 +0000
Message-ID: <134386.c900146494@nixpkgs.nixlore.dev>
In-Reply-To: <134386@nixpkgs.nixlore.dev>
References: <134386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134386#issuecomment-900146494
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  dontFixup = true is more to keep the same behavior as was the original.

i agree, but one of the main arguments, why the phases should be deprecated was,that the `fixup-phase` was missing.
