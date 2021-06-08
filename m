From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.wide-word: unbreak
Date: Tue, 08 Jun 2021 14:50:06 +0000
Message-ID: <126210.c856835440@nixpkgs.nixlore.dev>
In-Reply-To: <126210@nixpkgs.nixlore.dev>
References: <126210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126210#issuecomment-856835440
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

doing so builds 115 packages  which is not friendly to my laptop so I wonder if that should be mandatory or not (for instance is this PR mergeable as is ?) ? doing it via a github job might be too costly but this could be alleviated by a cronjob ?
