From: "jfroche" <jfroche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-runner: fix path to `ldd` and `ldconfig`
Date: Fri, 09 Dec 2022 12:35:07 +0000
Message-ID: <205294.c1344253604@nixpkgs.nixlore.dev>
In-Reply-To: <205294@nixpkgs.nixlore.dev>
References: <205294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205294#issuecomment-1344253604
X-GitHub-Login: jfroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veehaitch ok with that ? `glibc` package has `lib` as first output and doesn't include `bin` here
