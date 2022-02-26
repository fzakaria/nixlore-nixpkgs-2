From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.sanic: disable due to GHSA-7p79-6x2v-5h88
Date: Sat, 26 Feb 2022 09:21:58 +0000
Message-ID: <161869.r894391650@nixpkgs.nixlore.dev>
In-Reply-To: <161869@nixpkgs.nixlore.dev>
References: <161869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161869#pullrequestreview-894391650
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[20.12.6](https://github.com/sanic-org/sanic/releases/tag/v20.12.6) adds a check for Python 3.10.

Would us require to go with [21.12.1](https://github.com/sanic-org/sanic/releases/tag/v21.12.1) to enable it for Python 3.10 again.
