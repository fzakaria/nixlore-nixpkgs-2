From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-09-28
Date: Sun, 08 Oct 2023 06:19:28 +0000
Message-ID: <257792.c1751934431@nixpkgs.nixlore.dev>
In-Reply-To: <257792@nixpkgs.nixlore.dev>
References: <257792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257792#issuecomment-1751934431
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested building both, einops had an issue were jupyter contrary to cc340c1b11d3da1057c4e7352bbc55694cc0e308 message was being used for the test phase, added it back.
