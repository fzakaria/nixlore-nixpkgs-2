From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] .github/workflows/update-terraform-providers.yml: re-enable
Date: Fri, 07 Oct 2022 08:43:34 +0000
Message-ID: <194825.c1271301071@nixpkgs.nixlore.dev>
In-Reply-To: <194825@nixpkgs.nixlore.dev>
References: <194825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194825#issuecomment-1271301071
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Traceback (most recent call last):
  File "/nix/store/w67169jnq7c64x2kbk5xibqh9figky4k-update.py", line 244, in <module>
    main(args.max_workers, args.keep_going, args.commit, args.packages)
  File "/nix/store/w67169jnq7c64x2kbk5xibqh9figky4k-update.py", line 220, in main
    confirm = input('Press Enter key to continue...')
EOFError: EOF when reading a line
Press Enter key to continue...
Error: Process completed with exit code 1.
```
