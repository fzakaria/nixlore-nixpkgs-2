From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openboardview: init at 9.0.3
Date: Mon, 27 Jun 2022 14:42:24 +0000
Message-ID: <179082.c1167441950@nixpkgs.nixlore.dev>
In-Reply-To: <179082@nixpkgs.nixlore.dev>
References: <179082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179082#issuecomment-1167441950
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It launches but I get this when I try to open a file:
```
DEBUG: Failed loading libgtk-3.so.0: libgtk-3.so.0: cannot open shared object file: No such file or directory
DEBUG: Failed loading libgtk-x11-2.0.so.0: libgtk-x11-2.0.so.0: cannot open shared object file: No such file or directory
ERROR: Cannot show open file dialog: no GTK library available.
```
