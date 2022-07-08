From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/85] vscode-extensions.ms-python.python: 2022.0.1814523869 -> 2022.9.11791004
Date: Fri, 08 Jul 2022 03:55:08 +0000
Message-ID: <179530.c1178517532@nixpkgs.nixlore.dev>
In-Reply-To: <179530@nixpkgs.nixlore.dev>
References: <179530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179530#issuecomment-1178517532
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what I get in my "Python" Output pane each time I try to launch the debugger:

```
DAP Server launched with command: /nix/store/w40bq29lkxlsg1n8qc3l7cmlj6d0s2a0-python3-3.8.9-env/bin/python /nix/store/w14zfqvj74irxfc6rqfavkayhvvsqc8c-vscode-extension-ms-python-python-2022.9.11791004/share/vscode/extensions/ms-python.python/pythonFiles/lib/python/debugpy/adapter
```

However, does not stop on the breakpoint, immediately existing without any meaningful errors.
