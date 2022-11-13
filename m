From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-providers.gitlab: 3.18.0 -> 3.19.0
Date: Sun, 13 Nov 2022 11:46:50 +0000
Message-ID: <200642.c1312710350@nixpkgs.nixlore.dev>
In-Reply-To: <200642@nixpkgs.nixlore.dev>
References: <200642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200642#issuecomment-1312710350
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That makes gitlab the most complicated provider we package ... 

We've removed providers that were difficult to package before, really don't want the precedent of having this in nixpkgs, especially we we have a decent alternative available.
