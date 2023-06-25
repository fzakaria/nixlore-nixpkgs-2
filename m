From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse: compress tarball
Date: Sun, 25 Jun 2023 17:18:12 +0000
Message-ID: <238901.c1606170813@nixpkgs.nixlore.dev>
In-Reply-To: <238901@nixpkgs.nixlore.dev>
References: <238901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238901#issuecomment-1606170813
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for working on this. I'm not really happy with needing a darwin machine to compute the darwin src hash for each future update. Can we maybe figure out how darwin tar behaves differently?
