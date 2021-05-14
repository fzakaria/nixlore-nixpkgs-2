From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresqlBackup: add types
Date: Fri, 14 May 2021 15:14:10 +0000
Message-ID: <111427.c841306410@nixpkgs.nixlore.dev>
In-Reply-To: <111427@nixpkgs.nixlore.dev>
References: <111427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111427#issuecomment-841306410
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
systemd[1]: postgresqlBackup-miniflux.timer: Cannot add dependency job, ignoring: Unit postgresqlBackup-miniflux.timer has a bad unit file setting.
```

This is just not okay this way.
