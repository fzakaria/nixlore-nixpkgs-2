From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS modules: chmod leaves opportunity to leak secrets
Date: Tue, 01 Apr 2025 05:39:49 +0000
Message-ID: <121293.c2768153295@nixpkgs.nixlore.dev>
In-Reply-To: <121293@nixpkgs.nixlore.dev>
References: <121293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121293#issuecomment-2768153295
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given https://github.com/NixOS/nixpkgs/pull/121427#issuecomment-831141768, do I understand correctly that all the PRs titled `prefer 'install' over *` actually did nothing to fix the leaks or even reintroduced it?
