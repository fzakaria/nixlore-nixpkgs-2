From: "punkeel" <punkeel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Darwin] ruby error on ripgrep install
Date: Tue, 27 Oct 2020 22:10:04 +0000
Message-ID: <101877.c717569867@nixpkgs.nixlore.dev>
In-Reply-To: <101877@nixpkgs.nixlore.dev>
References: <101877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101877#issuecomment-717569867
X-GitHub-Login: punkeel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've picked this title as I don't understand why ripgrep depends on ruby; and why a pre-built package isn't available — is it because Hydra fails to compile ripgrep?

EDIT/ happy to close this ticket seeing ruby is the likely root cause, if it's expected to depend on ruby here
