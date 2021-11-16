From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: unlock for 5.15
Date: Tue, 16 Nov 2021 08:53:12 +0000
Message-ID: <145458.c970054318@nixpkgs.nixlore.dev>
In-Reply-To: <145458@nixpkgs.nixlore.dev>
References: <145458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145458#issuecomment-970054318
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm extremely unhappy with this “solution” because in a few weeks we will have the exact same problem again and now the upstream compatibility notes do not hold anymore, but the branch-off for 21.11 is imminent, so this should just be merged to at least have something to work with.
