From: "teu5us" <teu5us@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposing another implementation of lisp-modules
Date: Wed, 15 Jun 2022 17:45:57 +0000
Message-ID: <155851.c1156759663@nixpkgs.nixlore.dev>
In-Reply-To: <155851@nixpkgs.nixlore.dev>
References: <155851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155851#issuecomment-1156759663
X-GitHub-Login: teu5us
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried this in 22.05. Besides the fact, that cl-async won't load the second time, it also breaks the same way when I `require` it the first time
