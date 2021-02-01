From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cppcheck-htmlreport doesn't work
Date: Mon, 01 Feb 2021 12:29:21 +0000
Message-ID: <111303.c770821089@nixpkgs.nixlore.dev>
In-Reply-To: <111303@nixpkgs.nixlore.dev>
References: <111303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111303#issuecomment-770821089
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also curious **exactly** why `python` is being picked up. Taking a **very** quick look over the derivation I can only assume `python` is being picked up by one of the other inputs, but I really would like to understand concretely why.
