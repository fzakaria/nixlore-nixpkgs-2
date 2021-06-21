From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mautrix-telegram: 0.9.0 -> 0.10.0
Date: Mon, 21 Jun 2021 17:23:43 +0000
Message-ID: <126872.c865212746@nixpkgs.nixlore.dev>
In-Reply-To: <126872@nixpkgs.nixlore.dev>
References: <126872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126872#issuecomment-865212746
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mautrix-signal should override the mautrix version.
This needs to be merged however because we have a version of ruamel.yaml in python-unstable that's only supported by mautrix-telegram 0.10.0.
