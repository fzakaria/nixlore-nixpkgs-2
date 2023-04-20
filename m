From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.asyncsleepiq: 1.2.3 -> 1.3.2
Date: Thu, 20 Apr 2023 05:46:04 +0000
Message-ID: <227188.c1515747943@nixpkgs.nixlore.dev>
In-Reply-To: <227188@nixpkgs.nixlore.dev>
References: <227188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227188#issuecomment-1515747943
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
homeassistant-test-sleepiq> ImportError while loading conftest '/build/homeassistant-2023.4.5/tests/components/sleepiq/conftest.py'.
homeassistant-test-sleepiq> tests/components/sleepiq/conftest.py:7: in <module>
homeassistant-test-sleepiq>     from asyncsleepiq import (
homeassistant-test-sleepiq> E   ImportError: cannot import name 'Side' from 'asyncsleepiq' (unknown location)
