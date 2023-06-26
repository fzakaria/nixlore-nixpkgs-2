From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: 4.14.0 -> 4.14.1
Date: Mon, 26 Jun 2023 21:02:31 +0000
Message-ID: <240001.r1499429937@nixpkgs.nixlore.dev>
In-Reply-To: <240001@nixpkgs.nixlore.dev>
References: <240001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240001#pullrequestreview-1499429937
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built locally:
```
❯ ./result/bin/code-server 
[2023-06-26T21:01:31.072Z] info  Wrote default config file to ~/.config/code-server/config.yaml
[2023-06-26T21:01:31.289Z] info  code-server 4.14.1 70aa1b77226ea40e5d661103de7b354f742a76df
[2023-06-26T21:01:31.289Z] info  Using user-data-dir ~/.local/share/code-server
[2023-06-26T21:01:31.295Z] info  Using config file ~/.config/code-server/config.yaml
[2023-06-26T21:01:31.295Z] info  HTTP server listening on http://127.0.0.1:8080/
[2023-06-26T21:01:31.295Z] info    - Authentication is enabled
[2023-06-26T21:01:31.295Z] info      - Using password from ~/.config/code-server/config.yaml
[2023-06-26T21:01:31.295Z] info    - Not serving HTTPS
[2023-06-26T21:01:31.295Z] info  Session server listening on /home/pol/.local/share/code-server/code-server-ipc.sock
^C⏎                                                                                                                                                                                          ~/C/N/nixpkgs > code-server/bump-4.14.1 ❯
```
