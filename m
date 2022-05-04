From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.nbclient: always disable tests, fixes #171493
Date: Wed, 04 May 2022 20:19:12 +0000
Message-ID: <171572.c1117854871@nixpkgs.nixlore.dev>
In-Reply-To: <171572@nixpkgs.nixlore.dev>
References: <171572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171572#issuecomment-1117854871
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You would need to disable the entire file because the import will fail.

Yes, that's what I meant. Presumably there are other test files though?
