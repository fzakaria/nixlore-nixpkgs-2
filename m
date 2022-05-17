From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The `mkShell` should set `NIX_NO_SELF_RPATH = true;` by default
Date: Tue, 17 May 2022 07:55:45 +0000
Message-ID: <173025.c1128538290@nixpkgs.nixlore.dev>
In-Reply-To: <173025@nixpkgs.nixlore.dev>
References: <173025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173025#issuecomment-1128538290
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just a heads up; I'm not likely to address this issue. The stdenv has become too complicated and I don't know if it's going to break other people's use-cases.
