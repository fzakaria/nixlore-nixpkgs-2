From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jmeter: 5.4.1 -> 5.4.2
Date: Fri, 17 Dec 2021 12:19:51 +0000
Message-ID: <151080.c996680760@nixpkgs.nixlore.dev>
In-Reply-To: <151080@nixpkgs.nixlore.dev>
References: <151080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151080#issuecomment-996680760
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It will probably fix [CVE-2021-45046](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2021-45046) too, since log4j is running [2.16.0](https://github.com/apache/jmeter/compare/rel/v5.4.1...rel/v5.4.2) version.
