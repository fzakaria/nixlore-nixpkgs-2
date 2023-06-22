From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sysctl: raise default `vm.max_map_count` to 1048576
Date: Thu, 22 Jun 2023 13:22:53 +0000
Message-ID: <238459.c1602632382@nixpkgs.nixlore.dev>
In-Reply-To: <238459@nixpkgs.nixlore.dev>
References: <238459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238459#issuecomment-1602632382
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To me the line does not appear to be necessary because the default was raised and won't be lowered. so shouldn't redundant settings be removed Did the same(though they were tests) in [54ece05](https://github.com/NixOS/nixpkgs/commit/54ece050b8ff6ce12a665832b2c83bfd925ce8a3)

As in many instances of such behaviors, the problem is not here. The problem is: you didn't bother answering to that comment, there was no hurry for that PR. Maybe you should have commented this before merging.

The question, whether, you already did it or not, is irrelevant. I do not have eyes everywhere. :)
