From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandoc: Add bash completions
Date: Tue, 24 May 2022 06:39:00 +0000
Message-ID: <174054.r982665139@nixpkgs.nixlore.dev>
In-Reply-To: <174054@nixpkgs.nixlore.dev>
References: <174054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174054#pullrequestreview-982665139
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good. [Does not look like](https://github.com/jgm/pandoc/blob/ae8ed408b03688f4ddf6a13d0e55fba9138c6eb9/src/Text/Pandoc/App/CommandLineOptions.hs#L825) it supports completions for other shells, the installation directory looks okay too.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
