From: "masipcat" <masipcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Chatty and feedbackd
Date: Sun, 16 Aug 2020 11:32:55 +0000
Message-ID: <94820.c674515327@nixpkgs.nixlore.dev>
In-Reply-To: <94820@nixpkgs.nixlore.dev>
References: <94820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94820#issuecomment-674515327
X-GitHub-Login: masipcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added chatty-with-plugins. Successfully tested the following ones:

```
plugins = [ pkgs.pidgin-carbons pkgs.purple-lurch pkgs.telegram-purple ];
```
