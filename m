From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oculante: 0.6.41 -> 0.6.58
Date: Sat, 01 Apr 2023 12:41:03 +0000
Message-ID: <222020.c1492959678@nixpkgs.nixlore.dev>
In-Reply-To: <222020@nixpkgs.nixlore.dev>
References: <222020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222020#issuecomment-1492959678
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Build is failing on ofborg:

That is weird, it used to build for me locally. Could it be that upstream has changed the crate underneath? I have switched it to `0.6.58` , which builds locally again for me.
