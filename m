From: "dustinlacewell" <dustinlacewell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: Service starts up before network; and doesn't shutdown properly
Date: Fri, 17 Dec 2021 22:46:23 +0000
Message-ID: <103158.c997074488@nixpkgs.nixlore.dev>
In-Reply-To: <103158@nixpkgs.nixlore.dev>
References: <103158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103158#issuecomment-997074488
X-GitHub-Login: dustinlacewell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm wondering if this gets merged to containerd before we release 22.05. ;)

The second workaround in this SO answer is just a systemd unit so I wonder if we could integrate that if they do not get this merged by then.

https://unix.stackexchange.com/questions/666963/docker-20-10-x-keeps-system-waiting-for-several-minutes-before-shutdown-or-reboo
