From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: refactor
Date: Fri, 08 Jan 2021 21:34:21 +0000
Message-ID: <105877.c757008713@nixpkgs.nixlore.dev>
In-Reply-To: <105877@nixpkgs.nixlore.dev>
References: <105877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105877#issuecomment-757008713
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm definitely in favor of option 1, i.e. not making the hash compulsory. However, I missed the reason why you didn't use `fetchTarball` for everything.
