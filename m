From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wkhtmltopdf-bin: add support for Linux
Date: Thu, 14 Jul 2022 15:58:28 +0000
Message-ID: <181407.c1184618089@nixpkgs.nixlore.dev>
In-Reply-To: <181407@nixpkgs.nixlore.dev>
References: <181407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181407#issuecomment-1184618089
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the motivation for this? We already have `wkhtmltopdf` built from source, right?

The `wkhtmltopdf` we have is not built using a patched QA (see #96379) so we've seen issues using it.
