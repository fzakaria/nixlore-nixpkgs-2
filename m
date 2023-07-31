From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update request: speedtest_exporter
Date: Mon, 31 Jul 2023 09:29:18 +0000
Message-ID: <233062.c1658004481@nixpkgs.nixlore.dev>
In-Reply-To: <233062@nixpkgs.nixlore.dev>
References: <233062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233062#issuecomment-1658004481
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@colemickens: I'm using https://github.com/caarlos0/speedtest-exporter now. It depends on proprietary speedtest program, see https://github.com/caarlos0/speedtest-exporter/issues/13. Unfortunately, the open source alternative, https://github.com/sivel/speedtest-cli, doesn't doesn't seem like a good alternative either (AFAIR, it's not well maintained and has bugs?).
