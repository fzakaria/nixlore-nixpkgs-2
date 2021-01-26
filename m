From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Test whether all agda packages build on CI
Date: Tue, 26 Jan 2021 11:52:27 +0000
Message-ID: <98209.c767493304@nixpkgs.nixlore.dev>
In-Reply-To: <98209@nixpkgs.nixlore.dev>
References: <98209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98209#issuecomment-767493304
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe if this is added to passthru.tests in the agda builder, then it will be automatically built on every agda pr

Where exactly would I add that? In the definition of `withPackages'`? That would be recursive then, though
