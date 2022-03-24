From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `xserver.enable` needs to be true for `programs.ssh.askPassword` to have an effect
Date: Thu, 24 Mar 2022 21:13:39 +0000
Message-ID: <139546.c1078333205@nixpkgs.nixlore.dev>
In-Reply-To: <139546@nixpkgs.nixlore.dev>
References: <139546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139546#issuecomment-1078333205
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#150270 added a `services.ssh.enableAskPassword` flag. Maybe that solves this issue?
