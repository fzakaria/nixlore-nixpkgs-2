From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: check config file syntax at build time
Date: Sun, 21 Mar 2021 23:11:41 +0000
Message-ID: <92929.c803677016@nixpkgs.nixlore.dev>
In-Reply-To: <92929@nixpkgs.nixlore.dev>
References: <92929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92929#issuecomment-803677016
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've stated my opinion... in that I agree with your opinion: ignore checking on cross compile and print a warning. That seems like the most reasonable and scales as a generic (enough) solution we can use anywhere.

If @Ma27 didn't tell me not to then I'd merge that. 🤷‍♂️
