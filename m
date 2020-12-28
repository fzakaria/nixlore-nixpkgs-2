From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duplicacy: 2.3.0 -> 2.7.2
Date: Mon, 28 Dec 2020 07:20:05 +0000
Message-ID: <107767.r559023078@nixpkgs.nixlore.dev>
In-Reply-To: <107767@nixpkgs.nixlore.dev>
References: <107767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107767#pullrequestreview-559023078
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me.

```bash
[nix-shell:~/.cache/nixpkgs-review/pr-107767/results/duplicacy/bin]$ ./duplicacy 
NAME:
   duplicacy - A new generation cloud backup tool based on lock-free deduplication

USAGE:
   duplicacy [global options] command [command options] [arguments...]
   
VERSION:
   2.7.2 (unofficial)
   
COMMANDS:
   init         Initialize the storage if necessary and the current directory as the repository
   backup       Save a snapshot of the repository to the storage
[...]
```

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
