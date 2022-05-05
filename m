From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zerotierone: 1.8.4 -> 1.8.9
Date: Thu, 05 May 2022 19:42:52 +0000
Message-ID: <171698.c1118980371@nixpkgs.nixlore.dev>
In-Reply-To: <171698@nixpkgs.nixlore.dev>
References: <171698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171698#issuecomment-1118980371
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

re: the ofborg-eval error, is referencing `Cargo.lock` from the source verboten for some reason?  and fetching it separately from github, sha256 and all, also?  if so, I have no idea what to do about this :shrug:
(I mean I could just replicate it locally, but ugh)
