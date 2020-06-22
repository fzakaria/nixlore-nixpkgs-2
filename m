From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] systemd: apply patch for CVE-2020-13776
Date: Mon, 22 Jun 2020 10:53:22 +0000
Message-ID: <91048.c647441852@nixpkgs.nixlore.dev>
In-Reply-To: <91048@nixpkgs.nixlore.dev>
References: <91048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91048#issuecomment-647441852
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> CVE-2020-13776 is fixed by 156a5fd297b61bce31630d7a52c15614bf784843. See the https://github.com/systemd/systemd/pull/15991/files#diff-15f67a613ddd6933b407b80c01f2ae5eR53 test. In that regard, this PR should be good.

Agreed, let's merge this into `staging-20.03`.
