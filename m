From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: openvscode-server
Date: Sun, 14 Nov 2021 03:16:20 +0000
Message-ID: <140344.c968197745@nixpkgs.nixlore.dev>
In-Reply-To: <140344@nixpkgs.nixlore.dev>
References: <140344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140344#issuecomment-968197745
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I just *did* notice a difference. OpenVSCode server blocked me from installing extensions that Code-Server allowed (or maybe isn't new enough to try and block?). And I don't have an override but there might exist a way?

Are you on the OpenVSCodeServer Discord @dguenther , or are you both @ghuntley maybe on Matrix? We could spin up a room to share notes?

(EDIT: turns out the one extension it did block was the bracket colorizer, but 1) it wasn't working in code-server anyway, and 2) I think there was a blog post and it's going to become built-in)
