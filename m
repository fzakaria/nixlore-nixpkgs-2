From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: fix cross compile
Date: Mon, 12 Sep 2022 08:39:21 +0000
Message-ID: <190379.c1243403834@nixpkgs.nixlore.dev>
In-Reply-To: <190379@nixpkgs.nixlore.dev>
References: <190379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190379#issuecomment-1243403834
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I learned yesterday evening this does not really fix cross compile because I did a mistake while testing but it at least fixes building with strictDeps which is a good step towards cross compilation.
