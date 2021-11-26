From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `yescrypt` user passwords do not function
Date: Fri, 26 Nov 2021 07:50:07 +0000
Message-ID: <147312.c979759840@nixpkgs.nixlore.dev>
In-Reply-To: <147312@nixpkgs.nixlore.dev>
References: <147312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147312#issuecomment-979759840
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If yescrypt is now the default then I consider this a release blocker as we recommend mkpasswd in the manual
> 
> @amarshall

That might not be true with `passwd`, but for declarative passwords yes. I think for installation, the manual is still imperative, correct?
