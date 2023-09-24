From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ferm: use finalAttrs
Date: Sun, 24 Sep 2023 20:10:02 +0000
Message-ID: <257072.c1732658816@nixpkgs.nixlore.dev>
In-Reply-To: <257072@nixpkgs.nixlore.dev>
References: <257072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257072#issuecomment-1732658816
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All I know is that when I measured this when finalAttrs was first introduced, it significantly impacted eval time.
