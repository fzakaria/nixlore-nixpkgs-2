From: "jfvillablanca" <jfvillablanca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: llm (the Simon Willison one)
Date: Wed, 11 Oct 2023 06:28:01 +0000
Message-ID: <255320.c1756896907@nixpkgs.nixlore.dev>
In-Reply-To: <255320@nixpkgs.nixlore.dev>
References: <255320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255320#issuecomment-1756896907
X-GitHub-Login: jfvillablanca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i tried packaging this but it requires `sqlite-migrate` and `python-ulid` modules which are not yet in nixpkgs.
I will try to package the 2 missing modules
