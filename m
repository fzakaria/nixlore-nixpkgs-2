From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] #### Summary of this PR - Add pkg `paperless-ngx` - Remove pkg `paperless-ng` and add alias to `paperless-ngx`. `paperless-ngx` is backwards-compatible to `paperless-ng` and, so far, only contains minor improvements and bugfixes. There's no reason to keep `paperless-ng`, which won't be developed any further. - Rename `services.paperless-ng` to `services.paperless` and use package `paperless-ngx`. This is fully backwards compatible and works seamlessly for existing users of `paperless-ng`.
Date: Mon, 11 Apr 2022 15:56:42 +0000
Message-ID: <168287.closed.1649692602@nixpkgs.nixlore.dev>
In-Reply-To: <168287@nixpkgs.nixlore.dev>
References: <168287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168287
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closed without merging.
