From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-hypervisor-firmware: init at 0.4.2
Date: Tue, 28 Mar 2023 20:25:47 +0000
Message-ID: <223168.c1487548197@nixpkgs.nixlore.dev>
In-Reply-To: <223168@nixpkgs.nixlore.dev>
References: <223168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223168#issuecomment-1487548197
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested:
```
[root@nixos:~]# systemd-analyze time
Startup finished in 2.043s (kernel) + 1.387s (userspace) = 3.430s 
multi-user.target reached after 1.386s in userspace.
```

Good!
