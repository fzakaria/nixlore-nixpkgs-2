From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update crystal (init 1.1.1, 1.2.0)
Date: Thu, 14 Oct 2021 14:41:15 +0000
Message-ID: <141572.c943425283@nixpkgs.nixlore.dev>
In-Reply-To: <141572@nixpkgs.nixlore.dev>
References: <141572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141572#issuecomment-943425283
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I intend on removing 0_36 in a separate merge request to avoid backporting that. (Since someone on 21.05 might be relying on that version)

That would leave 1_0 (current), 1_1 (new), 1_2 (new)
