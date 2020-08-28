From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox: 79.0 -> 80.0, firefox-esr-78: 78.1.0esr -> 78.2.0esr, firefox-esr-68: 68.11.0esr -> 68.12.0esr
Date: Fri, 28 Aug 2020 17:34:19 +0000
Message-ID: <96454.c682973585@nixpkgs.nixlore.dev>
In-Reply-To: <96454@nixpkgs.nixlore.dev>
References: <96454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96454#issuecomment-682973585
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

500--1000... isn't really a large rebuild.  That's way smaller than the usual FF updates where we had to bump nss.  But certainly, if you find a nice way of avoiding it, I won't mind.  My patch was a quick hack anyway; I don't understand why the problem started.
