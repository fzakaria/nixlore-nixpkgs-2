From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onefetch: 2.10.2 -> 2.11.0
Date: Mon, 24 Jan 2022 07:37:38 +0000
Message-ID: <156425.r860564550@nixpkgs.nixlore.dev>
In-Reply-To: <156425@nixpkgs.nixlore.dev>
References: <156425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156425#pullrequestreview-860564550
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/156425#issuecomment-1019799483)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-156425]$ ./results/onefetch/bin/onefetch /home/fab/nixpkgs/
         :::.    ':::::     ::::'          Fabian Affolter ~ git version 2.34.1
         '::::    ':::::.  ::::'           ------------------------------------
           ::::     '::::.:::::            Project: nixpkgs (989 branches, 102 tags)
     ......:::::..... ::::::::             HEAD: 8cc3513 (bump-meshtastic, origin/bump-meshtastic)
    :::::::::::::::::. ::::::    ::::.     Pending: 11+
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
