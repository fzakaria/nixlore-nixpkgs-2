From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra Maintenance: Complete. Please report issues here.
Date: Thu, 28 Jan 2021 16:12:45 +0000
Message-ID: <111017.c769194690@nixpkgs.nixlore.dev>
In-Reply-To: <111017@nixpkgs.nixlore.dev>
References: <111017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111017#issuecomment-769194690
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Jan 28 17:11:17 ceres systemd[1]: Starting hydra-init.service...
Jan 28 17:11:18 ceres hydra-init[8327]: upgrading Hydra schema from version 68 to 69
Jan 28 17:11:18 ceres hydra-init[8327]: executing SQL statement: create index IndexBuildOutputsPath on BuildOutputs using hash(path)
```
