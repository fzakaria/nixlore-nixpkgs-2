From: "rollschild" <rollschild@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coc-nvim (and other plugins in NeoVim) not working after latest update on unstable
Date: Fri, 17 Sep 2021 01:25:13 +0000
Message-ID: <138084.c921377750@nixpkgs.nixlore.dev>
In-Reply-To: <138084@nixpkgs.nixlore.dev>
References: <138084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138084#issuecomment-921377750
X-GitHub-Login: rollschild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto And I'm not using home manager, just a single configuration file. The example above I made a separate `vim.nix` file and did this:
```
(import ./vim.nix)
```
for demo purposes.
