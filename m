From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opendrop: missing openssl
Date: Wed, 14 Jun 2023 20:05:07 +0000
Message-ID: <237748.c1591898756@nixpkgs.nixlore.dev>
In-Reply-To: <237748@nixpkgs.nixlore.dev>
References: <237748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237748#issuecomment-1591898756
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Line in question: https://github.com/seemoo-lab/opendrop/blob/cbc7ca46a75bb2da4af9d406732ddf2192578388/opendrop/config.py#L134 it runs a subprocess call that needs openssl
