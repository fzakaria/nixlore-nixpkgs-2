From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] realmd: init
Date: Tue, 07 Nov 2023 01:23:09 +0000
Message-ID: <181145.c1797121705@nixpkgs.nixlore.dev>
In-Reply-To: <181145@nixpkgs.nixlore.dev>
References: <181145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181145#issuecomment-1797121705
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tidy'd up the commits and marked ready for review. Please feel free to test this out in a VM with an existing AD/FreeIPA. As it stands, joining a domain is done **imperatively** with the `realmd join` command. I will try to test this out in the coming days and report back (if I get around to it)
