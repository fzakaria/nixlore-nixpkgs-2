From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.9-jupyterlab_server-2.12.0 tests failing
Date: Fri, 15 Jul 2022 01:28:50 +0000
Message-ID: <176525.c1185078895@nixpkgs.nixlore.dev>
In-Reply-To: <176525@nixpkgs.nixlore.dev>
References: <176525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176525#issuecomment-1185078895
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`jupytext` is now fixed by #181547.

I am not sure if there is any other package related to Jupyter that needs fixing on Darwin so I can take a look.
