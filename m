From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hiksink: 1.2.0 -> 1.2.1
Date: Mon, 14 Feb 2022 09:32:02 +0000
Message-ID: <159496.r881363448@nixpkgs.nixlore.dev>
In-Reply-To: <159496@nixpkgs.nixlore.dev>
References: <159496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159496#pullrequestreview-881363448
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/159496#issuecomment-1038856592)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-159496]$ ./results/hiksink/bin/hik_sink -h
hik_sink 1.2.1
Hiksink camera events to MQTT service.

USAGE:
    hik_sink [OPTIONS]
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
