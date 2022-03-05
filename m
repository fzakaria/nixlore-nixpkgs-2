From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] expat: 2.4.6 -> 2.4.7
Date: Sat, 05 Mar 2022 23:54:18 +0000
Message-ID: <162889.c1059853990@nixpkgs.nixlore.dev>
In-Reply-To: <162889@nixpkgs.nixlore.dev>
References: <162889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162889#issuecomment-1059853990
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Feel free to push that change. In the meantime I've tested these changes on my local python-updates tree and it fixes a few regressions of the `xml.parsers.expat.ExpatError: out of memory: line 1, column 0` here and there.
