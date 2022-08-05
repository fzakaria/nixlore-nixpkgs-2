From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lsp-plugins: 1.2.1 -> 1.2.2
Date: Fri, 05 Aug 2022 14:30:23 +0000
Message-ID: <180649.r1063451376@nixpkgs.nixlore.dev>
In-Reply-To: <180649@nixpkgs.nixlore.dev>
References: <180649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180649#pullrequestreview-1063451376
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I just built this again, and it needed ``libXrandr`` as a buildInput.
No Idea if something changed since my first review or if @sb-child and me just happened to make the same mistake.
