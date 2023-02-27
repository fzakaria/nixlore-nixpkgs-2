From: "joelkoen" <joelkoen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rich-cli: fix dependency versions
Date: Mon, 27 Feb 2023 07:35:07 +0000
Message-ID: <217762.c1445841273@nixpkgs.nixlore.dev>
In-Reply-To: <217762@nixpkgs.nixlore.dev>
References: <217762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217762#issuecomment-1445841273
X-GitHub-Login: joelkoen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, that's a much better solution. I couldn't find `src.override` in your example and have used `fetchFromGitHub` instead.
