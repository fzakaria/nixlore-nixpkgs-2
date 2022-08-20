From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchFromGitHub cannot unpack for a certain repo
Date: Sat, 20 Aug 2022 10:59:51 +0000
Message-ID: <187570.c1221293582@nixpkgs.nixlore.dev>
In-Reply-To: <187570@nixpkgs.nixlore.dev>
References: <187570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187570#issuecomment-1221293582
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`rev = "refs/tags/v0.9.1";` works, I assume the fact that there is a branch with the same name causes problems.
