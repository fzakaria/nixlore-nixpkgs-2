From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mqttui: 0.14.0 -> 0.15.0
Date: Wed, 16 Feb 2022 07:49:01 +0000
Message-ID: <160191.r884083841@nixpkgs.nixlore.dev>
In-Reply-To: <160191@nixpkgs.nixlore.dev>
References: <160191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160191#pullrequestreview-884083841
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/160191#issuecomment-1041205805)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-160191-1]$ ./results/mqttui/bin/mqttui -h
MQTT TUI 0.15.0
EdJoPaTo <mqttui-rust@edjopato.de>
Subscribe to a MQTT Topic or publish something quickly from the terminal

USAGE:
    mqttui [OPTIONS] [TOPIC] [SUBCOMMAND]
[...]
```
Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
