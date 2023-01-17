From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: systemd: add systemd.user.tmpfiles.rules, systemd.user.tmpfiles.users.<name>.rules
Date: Tue, 17 Jan 2023 13:58:23 +0000
Message-ID: <207468.c1385466006@nixpkgs.nixlore.dev>
In-Reply-To: <207468@nixpkgs.nixlore.dev>
References: <207468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207468#issuecomment-1385466006
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: The option `systemd.user.tmpfiles.users' is used but not defined.
```

Will there be sane defaults here? I just pulled `master` and got a build error.
