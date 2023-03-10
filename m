From: "rtesse" <rtesse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rootcint not available
Date: Fri, 10 Mar 2023 08:48:59 +0000
Message-ID: <220160.c1463468581@nixpkgs.nixlore.dev>
In-Reply-To: <220160@nixpkgs.nixlore.dev>
References: <220160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220160#issuecomment-1463468581
X-GitHub-Login: rtesse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, 

Thanks a lot for the fix. I just have two questions: 

- Do I need to change the nix-channel by using: `nix-channel --add https://nixos.org/channels/nixpkgs-unstable`?
- I read in the documentation that there is a delay to update a channel but how can I update the derivations?  Is it sufficient to do `nix-channel --update` ?
