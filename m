From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] realmd: init
Date: Thu, 02 Nov 2023 21:40:03 +0000
Message-ID: <181145.c1791575590@nixpkgs.nixlore.dev>
In-Reply-To: <181145@nixpkgs.nixlore.dev>
References: <181145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181145#issuecomment-1791575590
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, from what I recall the only real testing method is to get a VM and to rebuild with my fork of nixpkgs as the source nixpkgs (probably much easier as a flake than standard) and then to attempt to use realmd to join a pre existing ActiveDirectory etc domain. 

I'll try to rebase my fork to the latest to make it a bit easier, and I dont mind handing out write access if anyone wants to chip in.
