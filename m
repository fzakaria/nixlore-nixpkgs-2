From: "evverx" <evverx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 110: libbpf-0.6.1: 2 advisories [6.5]
Date: Tue, 18 Jan 2022 09:21:16 +0000
Message-ID: <155331.c1015217994@nixpkgs.nixlore.dev>
In-Reply-To: <155331@nixpkgs.nixlore.dev>
References: <155331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155331#issuecomment-1015217994
X-GitHub-Login: evverx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it all started when https://www.openwall.com/lists/oss-security/2019/06/15/2 was posted. As far as I can remember the OSS-Fuzz project was opposed to the idea of filing CVEs automatically but eventually https://osv.dev/ was launched and since then those bash scripts (or whatever that is) have been automatically doing that. I've been trying to track them down since at least 2021 but unfortunately no luck so far.
