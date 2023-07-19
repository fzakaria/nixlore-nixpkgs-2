From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwndbg: 2022.12.19 -> 2023.07.17
Date: Wed, 19 Jul 2023 03:43:29 +0000
Message-ID: <222046.c1641368854@nixpkgs.nixlore.dev>
In-Reply-To: <222046@nixpkgs.nixlore.dev>
References: <222046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222046#issuecomment-1641368854
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is missing `capstone==5.0.0.post1` in nixpkgs for now (required version used in pwndbg). 
@Mic92 how to handle different version only for this python dependency? In nixpkgs we have right now capstone=4.0.2.
