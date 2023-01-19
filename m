From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deno: 1.29.3 -> 1.29.4
Date: Thu, 19 Jan 2023 01:24:40 +0000
Message-ID: <211227.c1396322860@nixpkgs.nixlore.dev>
In-Reply-To: <211227@nixpkgs.nixlore.dev>
References: <211227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211227#issuecomment-1396322860
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my point of view, the organization of the tests is over complicated. Could we move them into a single .js/.ts file with assertions inside, and run that instead.
