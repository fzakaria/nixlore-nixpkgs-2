From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: have powerpc64le use "ppc64le" to follow PEP600
Date: Thu, 16 Jun 2022 16:34:12 +0000
Message-ID: <168083.c1157884504@nixpkgs.nixlore.dev>
In-Reply-To: <168083@nixpkgs.nixlore.dev>
References: <168083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168083#issuecomment-1157884504
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we also change _PYTHON_SYSCONFIGDATA_NAME? It looks like that still contains "powerpc64le".
