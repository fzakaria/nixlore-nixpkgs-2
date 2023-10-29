From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] localsend: 1.11.1 -> 1.12.0, build from source
Date: Sun, 29 Oct 2023 07:18:58 +0000
Message-ID: <259901.c1784020038@nixpkgs.nixlore.dev>
In-Reply-To: <259901@nixpkgs.nixlore.dev>
References: <259901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259901#issuecomment-1784020038
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please rename the resulting binary, `result/bin/localsend_app` -> `result/bin/localsend`
> 
> Did you attempt to build from source on Darwin as well, or not?

Localsend has a cli. It seems it's not ready yet but maybe we want the keep the localsend binary name for it.
