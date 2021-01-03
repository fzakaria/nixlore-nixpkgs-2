From: "Thunderbottom" <Thunderbottom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-setup: free() Invalid Pointer
Date: Sun, 03 Jan 2021 16:51:28 +0000
Message-ID: <108262.c753644954@nixpkgs.nixlore.dev>
In-Reply-To: <108262@nixpkgs.nixlore.dev>
References: <108262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108262#issuecomment-753644954
X-GitHub-Login: Thunderbottom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I set up NixOS using [nixos-infect](https://github.com/elitak/nixos-infect), although I don't know if that should make any difference since deploying with `nixops` means that my host builds everything and then copies the closures to the server. Correct me if I am wrong but I think that means that there's nothing really in terms of configuration that is stored on the server?

I could try setting up a VM locally later this week and see if that works.
