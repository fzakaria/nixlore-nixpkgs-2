From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: junction window is slow
Date: Sun, 30 Oct 2022 09:23:05 +0000
Message-ID: <197908.c1296183460@nixpkgs.nixlore.dev>
In-Reply-To: <197908@nixpkgs.nixlore.dev>
References: <197908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197908#issuecomment-1296183460
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$  time re.sonny.Junction --terminate_after_init 
re.sonny.Junction --terminate_after_init  0.07s user 0.03s system 65% cpu 0.152 total
```

Note: the issue does not happen with the flatpak.
