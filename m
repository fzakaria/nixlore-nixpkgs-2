From: "oppiliappan" <oppiliappan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] statix: 0.3.1 -> 0.3.4
Date: Mon, 01 Nov 2021 02:24:49 +0000
Message-ID: <144057.c955873653@nixpkgs.nixlore.dev>
In-Reply-To: <144057@nixpkgs.nixlore.dev>
References: <144057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144057#issuecomment-955873653
X-GitHub-Login: oppiliappan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think having `doCheck = false` is fine for now. `statix` does not have any tests at the moment.
