From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-wrapper: prevent duplicate path entries
Date: Mon, 23 Nov 2020 13:52:14 +0000
Message-ID: <104665.c732174963@nixpkgs.nixlore.dev>
In-Reply-To: <104665@nixpkgs.nixlore.dev>
References: <104665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104665#issuecomment-732174963
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So will this have quadratic runtime in the length of `PATH` then?
