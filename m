From: "szhorvat" <szhorvat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feedback regarding igraph package
Date: Fri, 01 Apr 2022 07:18:17 +0000
Message-ID: <166573.c1085523128@nixpkgs.nixlore.dev>
In-Reply-To: <166573@nixpkgs.nixlore.dev>
References: <166573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166573#issuecomment-1085523128
X-GitHub-Login: szhorvat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. `OFF` means disabled, no risk of error. `AUTO` means enabled if available, no risk of error. `ON` means enabled unconditionally, error if unsupported.
