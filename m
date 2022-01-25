From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ip vrf exec fails with BPF error
Date: Tue, 25 Jan 2022 12:47:41 +0000
Message-ID: <145673.c1021150513@nixpkgs.nixlore.dev>
In-Reply-To: <145673@nixpkgs.nixlore.dev>
References: <145673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145673#issuecomment-1021150513
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What does "when run by hand mean"? Which user did you use? Did you use `sudo`? Did you increase the memlock before?

Also, please share the *full* unit including the logs, a single ExecStart isn't really helpful.
