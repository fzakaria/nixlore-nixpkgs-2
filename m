From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] linux: Enable BPF_UNPRIV_DEFAULT_OFF in 5.15
Date: Mon, 21 Mar 2022 15:17:27 +0000
Message-ID: <165122.c1074028911@nixpkgs.nixlore.dev>
In-Reply-To: <165122@nixpkgs.nixlore.dev>
References: <165122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165122#issuecomment-1074028911
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The  commit is missing the cherry-pick remark that should be added via the `-x` flag. Can you fix that? It was documented in step 4.
