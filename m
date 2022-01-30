From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntrack: use python3
Date: Sun, 30 Jan 2022 07:31:03 +0000
Message-ID: <157363.c1025087781@nixpkgs.nixlore.dev>
In-Reply-To: <157363@nixpkgs.nixlore.dev>
References: <157363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157363#issuecomment-1025087781
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe it is optional and it is the same as removing `python2` altogether?

No:
```
checking for a Python interpreter with version >= 2.3.5... none
configure: error: no suitable Python interpreter found
```
