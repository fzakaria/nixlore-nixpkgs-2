From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpcap: move dev things to extra output
Date: Mon, 16 May 2022 20:46:57 +0000
Message-ID: <170415.c1128119478@nixpkgs.nixlore.dev>
In-Reply-To: <170415@nixpkgs.nixlore.dev>
References: <170415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170415#issuecomment-1128119478
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even that should support pcap-config: https://github.com/appneta/tcpreplay/blob/09f07748dcabe3d58961f123f31dd0f75198a389/configure.ac?rgh-link-date=2022-05-16T19%3A48%3A02Z#L500-L501

It does not look like the packages are especially critical so we could leave them for ZHF or their maintainers to fix them.
