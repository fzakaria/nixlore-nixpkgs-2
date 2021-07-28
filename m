From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpodder: Crash and coredump when trying to import OPML file
Date: Wed, 28 Jul 2021 03:23:49 +0000
Message-ID: <131558.c887980069@nixpkgs.nixlore.dev>
In-Reply-To: <131558@nixpkgs.nixlore.dev>
References: <131558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131558#issuecomment-887980069
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is quite a footgun, can we disable `strictDeps` from `gappsWrapperHook` somehow?
