From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libusb1 - enable build with examples
Date: Mon, 26 Dec 2022 19:25:07 +0000
Message-ID: <207513.c1365398210@nixpkgs.nixlore.dev>
In-Reply-To: <207513@nixpkgs.nixlore.dev>
References: <207513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207513#issuecomment-1365398210
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I know, there's no idiomatic way to prevent the mass rebuild here.

That's ok though, just retarget this PR to the `staging` branch. Please follow the instructions in  [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging) on how to do this correctly without causing a mass ping.
