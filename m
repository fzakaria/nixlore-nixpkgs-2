From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasabiwallet: 2.0.2 -> 2.0.2.1
Date: Fri, 12 Aug 2022 19:57:53 +0000
Message-ID: <186155.c1213467445@nixpkgs.nixlore.dev>
In-Reply-To: <186155@nixpkgs.nixlore.dev>
References: <186155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186155#issuecomment-1213467445
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mmahut Fails to run for me
```
2022-08-12 21:57:07.165 [1] CRITICAL	Program.Main (134)	System.DllNotFoundException: Unable to load shared library 'libICE.so.6' or one of its dependencies. In order to help diagnose loading problems, consider setting the LD_DEBUG environment variable: liblibICE.so.6: cannot open shared object file: No such file or directory
```
