From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CVE-2021-44228 (Apache log4j) tracking issue
Date: Fri, 17 Dec 2021 12:15:55 +0000
Message-ID: <150288.c996678449@nixpkgs.nixlore.dev>
In-Reply-To: <150288@nixpkgs.nixlore.dev>
References: <150288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150288#issuecomment-996678449
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR for Jmeter already submitted (#151080).

It will probably fix  [CVE-2021-45046](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2021-45046) too, since log4j is running [2.16.0](https://github.com/apache/jmeter/compare/rel/v5.4.1...rel/v5.4.2) version.
