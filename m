From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: only set CC when cross-compiling
Date: Tue, 23 Jun 2020 19:24:59 +0000
Message-ID: <91347.c648370007@nixpkgs.nixlore.dev>
In-Reply-To: <91347@nixpkgs.nixlore.dev>
References: <91347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91347#issuecomment-648370007
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I don't quite understand is why CC_FOR_TARGET is set for a non-cross compile build?
