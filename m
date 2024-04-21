From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Advanced options
Date: Sun, 21 Apr 2024 13:35:58 +0000
Message-ID: <257300.c2068046292@nixpkgs.nixlore.dev>
In-Reply-To: <257300@nixpkgs.nixlore.dev>
References: <257300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257300#issuecomment-2068046292
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could move this responsibility out of the core module system, so that it's extensible, and a question that each module system application can answer for itself (where NixOS is one of those applications). See
* #305741
