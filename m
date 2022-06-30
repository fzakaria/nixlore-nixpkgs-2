From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnupg: 2.3.4 -> 2.3.6, patch for CVE-2022-34903
Date: Thu, 30 Jun 2022 10:50:25 +0000
Message-ID: <176598.c1171067505@nixpkgs.nixlore.dev>
In-Reply-To: <176598@nixpkgs.nixlore.dev>
References: <176598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176598#issuecomment-1171067505
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the status here? A GnuPG vulnerability has [just been disclosed](https://seclists.org/oss-sec/2022/q2/216), and the patch doesn't apply cleanly to 2.3.4, so it would be great to get this in.

I believe this is ready to go, will test a bit today with TPM2 and smart cards.

(I've not verified that all patches still are relevant though)
