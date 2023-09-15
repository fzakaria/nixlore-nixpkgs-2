From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] go: upgrade bootstrap to 1.18
Date: Fri, 15 Sep 2023 03:56:44 +0000
Message-ID: <241776.c1720471988@nixpkgs.nixlore.dev>
In-Reply-To: <241776@nixpkgs.nixlore.dev>
References: <241776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241776#issuecomment-1720471988
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're now using 1.21 to bootstrap `go_1_21` and I'll be changing the default go to 1.21 in the next couple of weeks.

Both `go_1_18`, `go_1_19` are EOL and could be removed.

Closing this as the churn isn't really worth it but thanks anyway for the PR.
