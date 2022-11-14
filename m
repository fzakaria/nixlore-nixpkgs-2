From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `nixosOptionsDoc`: add `markdownByDefault`, error handling
Date: Mon, 14 Nov 2022 14:08:17 +0000
Message-ID: <200646.r1179177606@nixpkgs.nixlore.dev>
In-Reply-To: <200646@nixpkgs.nixlore.dev>
References: <200646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200646#pullrequestreview-1179177606
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

better error messages are great :+1:

seems innocuous enough, but note that this is pretty much what we wanted to eventually get to with what is now `allowDocBook = false` and were argued out of doing: https://github.com/NixOS/nixpkgs/pull/189318#issuecomment-1242413669
