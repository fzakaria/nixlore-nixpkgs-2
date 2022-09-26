From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fclones: 0.28.0 -> 0.29.0
Date: Mon, 26 Sep 2022 17:32:58 +0000
Message-ID: <193045.c1258383878@nixpkgs.nixlore.dev>
In-Reply-To: <193045@nixpkgs.nixlore.dev>
References: <193045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193045#issuecomment-1258383878
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg failed on `x86_64-linux`
I couldn't replicate the errors, but it looks like something `dontUseCargoParallelTests` might be able to fix
