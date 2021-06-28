From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vault-bin: wrap with gawk glibc
Date: Mon, 28 Jun 2021 23:50:09 +0000
Message-ID: <128516.c870121819@nixpkgs.nixlore.dev>
In-Reply-To: <128516@nixpkgs.nixlore.dev>
References: <128516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128516#issuecomment-870121819
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`getent` is used by the vault agent, you probably won't see it during usual operation otherwise...
