From: "pecigonzalo" <pecigonzalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyopenssl fails to build on aarch64-darwin
Date: Sun, 17 Jul 2022 21:21:32 +0000
Message-ID: <175875.c1186609406@nixpkgs.nixlore.dev>
In-Reply-To: <175875@nixpkgs.nixlore.dev>
References: <175875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175875#issuecomment-1186609406
X-GitHub-Login: pecigonzalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Potentially, but I'm not suggesting people mix channels (I so without any issues), I just want to show an example that would work in case you do as well, as I struggled with that for a bit.

Unfortunately, some packages (like dnstools) do not work in anything newer on M1.
