From: "excogitation" <excogitation@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geth: initial service
Date: Sun, 03 Jan 2021 00:51:42 +0000
Message-ID: <106983.c753550312@nixpkgs.nixlore.dev>
In-Reply-To: <106983@nixpkgs.nixlore.dev>
References: <106983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106983#issuecomment-753550312
X-GitHub-Login: excogitation
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did a quick test synching goerli. Looks to be working.
![Screenshot from 2021-01-03 01-45-46](https://user-images.githubusercontent.com/1671762/103469490-e1c8c900-4d65-11eb-8220-549ca812ad64.png)

Wouldn't it make sense to have "ipcdisable" as an option to be able to enable attaching to geth?
