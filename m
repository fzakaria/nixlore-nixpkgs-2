From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zigbee2mqtt: 1.14.1 -> 1.14.2
Date: Mon, 03 Aug 2020 10:34:40 +0000
Message-ID: <94583.c667947741@nixpkgs.nixlore.dev>
In-Reply-To: <94583@nixpkgs.nixlore.dev>
References: <94583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94583#issuecomment-667947741
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests seem to have been skipped

- The following builds were skipped because they don't evaluate on x86_64-linux: zigbee2mqtt.passthru.tests
- The following builds were skipped because they don't evaluate on aarch64-linux: zigbee2mqtt.passthru.tests

Anyone has a clue why?
