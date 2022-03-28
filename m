From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: breitbandmessung build fails due to missing command: autoPatchelfFile
Date: Mon, 28 Mar 2022 14:36:13 +0000
Message-ID: <166086.c1080735856@nixpkgs.nixlore.dev>
In-Reply-To: <166086@nixpkgs.nixlore.dev>
References: <166086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166086#issuecomment-1080735856
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `autoPatchelfFile` was removed in https://github.com/NixOS/nixpkgs/commit/7b9fd5d1c9802131ca0a01ff08a3ff64379d2df4 as part of https://github.com/NixOS/nixpkgs/pull/149731.
@layus, was this change intended?
