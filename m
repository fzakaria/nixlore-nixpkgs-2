From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme: add missing setrlimit call for lego
Date: Tue, 25 Oct 2022 09:50:44 +0000
Message-ID: <197702.c1290285309@nixpkgs.nixlore.dev>
In-Reply-To: <197702@nixpkgs.nixlore.dev>
References: <197702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197702#issuecomment-1290285309
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~This might be a duplicate of #197513 , which was fixed in #197544 yesterday. Could you try with that patch please? It looks like the same error.~

I jumped the gun, sorry. How did you reproduce this error? It's evidently not covered by the test suite
