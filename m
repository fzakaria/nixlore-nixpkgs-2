From: "Tchekda" <Tchekda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: redis-desktop-manager Qt packaging isn't working
Date: Thu, 27 Jan 2022 10:42:35 +0000
Message-ID: <156506.c1023075373@nixpkgs.nixlore.dev>
In-Reply-To: <156506@nixpkgs.nixlore.dev>
References: <156506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156506#issuecomment-1023075373
X-GitHub-Login: Tchekda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> are there any alternative software for the time being, that achieve the same as redis-desktop-manager? 

I didn't find any alternative GUI for redis directly available in nixpkgs.
But I quickly wrapped a known CLI to have at least 1 tools to operate redis : https://github.com/NixOS/nixpkgs/pull/156740
