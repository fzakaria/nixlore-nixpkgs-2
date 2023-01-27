From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quantlib: init at 1.29
Date: Fri, 27 Jan 2023 03:51:11 +0000
Message-ID: <212755.c1405982394@nixpkgs.nixlore.dev>
In-Reply-To: <212755@nixpkgs.nixlore.dev>
References: <212755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212755#issuecomment-1405982394
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it seems to include some test files under `$out/bin`, is that intentional?
also, I'm not familiar with packaging of C libraries, should we split the outputs to stuff like `dev` and `lib`?
