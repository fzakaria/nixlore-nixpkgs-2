From: "kamushadenes" <kamushadenes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: 0.3.21 -> 0.3.23
Date: Tue, 09 Mar 2021 22:24:15 +0000
Message-ID: <114482.c794536965@nixpkgs.nixlore.dev>
In-Reply-To: <114482@nixpkgs.nixlore.dev>
References: <114482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114482#issuecomment-794536965
X-GitHub-Login: kamushadenes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After this update, I'm getting

```
Mar 09 19:17:56 enterprise pipewire-media-session[20252]: core 0x5621a4246860: can't find protocol 'PipeWire:Protocol:Native': Operation not supported
Mar 09 19:17:56 enterprise pipewire-media-session[20252]: can't start monitor: Operation not supported
```

Still investigating
