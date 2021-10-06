From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow configuring root as the owner of acme certificate files
Date: Wed, 06 Oct 2021 20:41:25 +0000
Message-ID: <140709.c937093744@nixpkgs.nixlore.dev>
In-Reply-To: <140709@nixpkgs.nixlore.dev>
References: <140709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140709#issuecomment-937093744
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Where root ownership is required LoadCredential is a feasible solution in my testing.

would it make sense to put a pointer to LoadCredential into the acme docs? next time we'll need we'll probably have forgotten about it again.
