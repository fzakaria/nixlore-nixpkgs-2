From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] homeassistant: 0.113.0 -> 0.113.3
Date: Sun, 02 Aug 2020 08:51:22 +0000
Message-ID: <94475.c667647058@nixpkgs.nixlore.dev>
In-Reply-To: <94475@nixpkgs.nixlore.dev>
References: <94475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94475#issuecomment-667647058
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed is flaky, I didn't run into this issue when I first ran the test, now I do.

The test was introduced in 0.113.2: https://github.com/home-assistant/core/pull/38311
