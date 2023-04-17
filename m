From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: fix sandboxed builds on darwin
Date: Mon, 17 Apr 2023 14:08:15 +0000
Message-ID: <217587.c1511425797@nixpkgs.nixlore.dev>
In-Reply-To: <217587@nixpkgs.nixlore.dev>
References: <217587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217587#issuecomment-1511425797
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so basically «nothing works on macOS with a reasonable build configuration» is getting upgraded to «significantly degraded internalisation support». And source builds seem to be a lot of work still. Not super-happy about All That, but it's an improvement for now.
