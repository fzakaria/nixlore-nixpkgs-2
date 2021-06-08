From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The rust writer is broken on darwin
Date: Tue, 08 Jun 2021 15:59:22 +0000
Message-ID: <126182.c856895325@nixpkgs.nixlore.dev>
In-Reply-To: <126182@nixpkgs.nixlore.dev>
References: <126182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126182#issuecomment-856895325
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should work as long as GHC is proper dep, because libiconv is propagated.
