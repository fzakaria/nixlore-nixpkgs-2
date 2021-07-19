From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: use named ref
Date: Mon, 19 Jul 2021 11:13:52 +0000
Message-ID: <130591.c882464226@nixpkgs.nixlore.dev>
In-Reply-To: <130591@nixpkgs.nixlore.dev>
References: <130591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130591#issuecomment-882464226
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin Thank you for your comment. I tried to explain in the PR. If I target staging, I'll probably never get ofborg to evaluate. As a hack I'm targeting master to get faster evaluation. Once people are happy, I will contact someone from the hydra team and will target staging. I'm still not sure this is the best way to proceed, I've seen other people doing it and it seems to work well.
