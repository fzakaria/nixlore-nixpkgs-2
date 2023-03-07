From: "ostrolucky" <ostrolucky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Many projects using `fetchFromGitHub` `src.rev` as a commit hash when it's now just the version
Date: Tue, 07 Mar 2023 17:55:40 +0000
Message-ID: <106543.c1458594165@nixpkgs.nixlore.dev>
In-Reply-To: <106543@nixpkgs.nixlore.dev>
References: <106543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106543#issuecomment-1458594165
X-GitHub-Login: ostrolucky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was just bitten by this. I've put commit hash in `rev` and spent a while finding out why it installs old version
