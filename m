From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 93: firefox-78.3.0esr: 17 advisories [8.8]
Date: Tue, 06 Oct 2020 22:35:37 +0000
Message-ID: <99757.c704589060@nixpkgs.nixlore.dev>
In-Reply-To: <99757@nixpkgs.nixlore.dev>
References: <99757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99757#issuecomment-704589060
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The remaining issues appear to be solved in the non-esr releases and might never receive backports to esr:
- CVE-2020-15675: https://bugzilla.mozilla.org/show_bug.cgi?id=1654211 (not public yet),
- CVE-2020-15674: https://bugzilla.mozilla.org/buglist.cgi?bug_id=1656063%2C1656064%2C1656067%2C1660293 (not public yet),
- CVE-2020-15668: https://bugzilla.mozilla.org/show_bug.cgi?id=1651520 (not public yet),
- CVE-2020-15671: https://bugzilla.mozilla.org/show_bug.cgi?id=1653862 (not public yet).
