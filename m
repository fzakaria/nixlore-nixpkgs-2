From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: 2022.2.1 -> 2022.2.2
Date: Fri, 04 Feb 2022 22:55:25 +0000
Message-ID: <158161.c1030413437@nixpkgs.nixlore.dev>
In-Reply-To: <158161@nixpkgs.nixlore.dev>
References: <158161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158161#issuecomment-1030413437
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ nom-build -A home-assistant-component-tests.energy -A home-assistant-component-tests.websocket_api
/nix/store/n5d3v4s0f8c7mh1kwpyccrv57ja204s2-homeassistant-test-energy-2022.2.2
/nix/store/pcxmgqrcncsiglfnhx6kr906xa0pmmx9-homeassistant-test-websocket_api-2022.2.2
```

Those two are working for me. Possibly flaky?
