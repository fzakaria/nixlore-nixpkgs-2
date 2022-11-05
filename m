From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jami: 20220726.1515.da8d1da -> 20220825.0828.c10f01f
Date: Sat, 05 Nov 2022 12:03:42 +0000
Message-ID: <198068.c1304519180@nixpkgs.nixlore.dev>
In-Reply-To: <198068@nixpkgs.nixlore.dev>
References: <198068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198068#issuecomment-1304519180
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not the CVEs fixed by the (unreleased) pjsip 0.13 I'm concerned about - it's the CVEs addressed by the pjsip 0.12.1 release, which almost certainly affect jami.

> Anyway, we can simply update pjsip. #199630

Awesome, didn't know we could mix & match. Will review when I can.
