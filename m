From: "haraldh" <haraldh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JetBrains applications/products installed using JetBrains Toolbox won't start
Date: Thu, 21 Mar 2024 14:50:08 +0000
Message-ID: <240444.c2012508312@nixpkgs.nixlore.dev>
In-Reply-To: <240444@nixpkgs.nixlore.dev>
References: <240444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240444#issuecomment-2012508312
X-GitHub-Login: haraldh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does setting
`export SSL_CERT_FILE="/etc/ssl/certs/ca-bundle.crt"`
help?
