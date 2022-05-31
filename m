From: "workflow" <workflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rmview: 3.1.1 fails to run on NixOS 22.05
Date: Tue, 31 May 2022 11:05:30 +0000
Message-ID: <175585.c1141990290@nixpkgs.nixlore.dev>
In-Reply-To: <175585@nixpkgs.nixlore.dev>
References: <175585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175585#issuecomment-1141990290
X-GitHub-Login: workflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding the wrapper back fixes this for me: https://github.com/NixOS/nixpkgs/pull/175589
