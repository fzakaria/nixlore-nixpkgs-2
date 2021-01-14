From: "phile314" <phile314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: slimserver fails to communicate with Spotify on Raspberry Pi 4
Date: Thu, 14 Jan 2021 07:19:26 +0000
Message-ID: <109270.c759978377@nixpkgs.nixlore.dev>
In-Reply-To: <109270@nixpkgs.nixlore.dev>
References: <109270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109270#issuecomment-759978377
X-GitHub-Login: phile314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah,yes, this is going to be problematic. As far as I remember, these plugins are installed using slimserver and are completely outside of the control of nixpkgs, right?

I think your proposed solution sounds like a good approach.
