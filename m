From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RStudio's visual markdown editor stays loading forever
Date: Thu, 28 Sep 2023 20:26:32 +0000
Message-ID: <210826.c1739958536@nixpkgs.nixlore.dev>
In-Reply-To: <210826@nixpkgs.nixlore.dev>
References: <210826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210826#issuecomment-1739958536
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kevinushey, @jgutman, @jmcphers - Hi there! Huge Posit/RStudio fans here :) We've been supporting a version of the open source RStudio in nixpkgs for several years now (desktop and server), but we haven't had any luck getting the Visual Editor to work. Nixpkgs is a unique package manager that handles dependencies all the way down the stack, and we've done a bit of hacking to get it working nicely here. The Visual Editor has been tricky for us to crack, however, because we don't understand the mechanics under the hood. Would any of you be available to answer a few questions? We're happy to do the leg work and heavy lifting, but we could really use a few hints. @Kupac, @jbedo, @b-rodrigues, @cfhammill
