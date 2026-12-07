From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lispPackages: Just use CL_SOURCE_REGISTRY, not both CL_SOURCE_REGISTRY and asdf:initialize-source-registry
Date: Mon, 07 Dec 2026 22:23:09 +0000
Message-ID: <154939.c7498017279@nixpkgs.nixlore.dev>
In-Reply-To: <154939@nixpkgs.nixlore.dev>
References: <154939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154939#issuecomment-7498017279
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The old lispPackages infrastructure is gone; the deprecated attributes became aliases in PR #309696 ("lisp-modules: move deprecated lisp attributes to aliases").

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
