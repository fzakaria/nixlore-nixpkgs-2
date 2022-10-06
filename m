From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strongswan: 5.9.7 -> 5.9.8
Date: Thu, 06 Oct 2022 18:51:26 +0000
Message-ID: <194342.c1270541482@nixpkgs.nixlore.dev>
In-Reply-To: <194342@nixpkgs.nixlore.dev>
References: <194342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194342#issuecomment-1270541482
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are quite a few changes in the 5.9.8 bump alone that could result in behaviour change and upstream do explicitly mention patching as an option https://www.strongswan.org/blog/2022/10/03/strongswan-vulnerability-(cve-2022-40617).html
