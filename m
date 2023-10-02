From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orbiton: 2.65.0 -> 2.65.1
Date: Mon, 02 Oct 2023 03:45:50 +0000
Message-ID: <258488.r1652073068@nixpkgs.nixlore.dev>
In-Reply-To: <258488@nixpkgs.nixlore.dev>
References: <258488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258488#pullrequestreview-1652073068
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for `./results/orbiton/bin/og` I get:

```
(og:2499600): GLib-GIO-ERROR **: 05:43:42.671: No GSettings schemas are installed on the system
Trace/breakpoint trap (core dumped)
```

`./results/orbiton/bin/o` seems to work fine for me
