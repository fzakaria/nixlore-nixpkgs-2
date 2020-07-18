From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Initial support for OpenRISC 1000
Date: Sat, 18 Jul 2020 01:31:38 +0000
Message-ID: <93368.c660402432@nixpkgs.nixlore.dev>
In-Reply-To: <93368@nixpkgs.nixlore.dev>
References: <93368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93368#issuecomment-660402432
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the stock newlib works, and doesn't require `CC=cc`, that sounds worth perusing to me. IMO `CC=cc` to me is a bad open as to that fork's maintainability: though that particular would be easy to fix, it makes me wonder what else is going on.
