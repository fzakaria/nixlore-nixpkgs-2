From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onagre: init at 1.0.0-alpha.0
Date: Wed, 29 Mar 2023 12:16:45 +0000
Message-ID: <223521.r1362959154@nixpkgs.nixlore.dev>
In-Reply-To: <223521@nixpkgs.nixlore.dev>
References: <223521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223521#pullrequestreview-1362959154
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
ERROR: The Cargo.lock contains git dependencies
This is currently not supported in the fixed-output derivation fetcher.
Use cargoLock.lockFile / importCargoLock instead.
```
