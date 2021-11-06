From: "sbellem" <sbellem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sgx-sdk: init at 2.14
Date: Sat, 06 Nov 2021 01:11:15 +0000
Message-ID: <126990.c962299954@nixpkgs.nixlore.dev>
In-Reply-To: <126990@nixpkgs.nixlore.dev>
References: <126990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126990#issuecomment-962299954
X-GitHub-Login: sbellem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sbellem @arcz now that [v2.15](https://01.org/intel-softwareguard-extensions/downloads/intel-sgx-linux-2.15-release) is available, let's switch to that? I can test it over the weekend if everything works as expected.

@arkivm How about we have both? In the context I work in, having v2.14 available would be convenient as some prototypes have not been upgraded to v2.15. I think we definitely want to have v2.15 as soon as possible as well. Just my thoughts.
