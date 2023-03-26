From: "bashfulrobot" <bashfulrobot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: _1password/_1password-gui ssh key support on NixOs (Gnome). 22.11
Date: Sun, 26 Mar 2023 15:32:58 +0000
Message-ID: <222991.c1484132729@nixpkgs.nixlore.dev>
In-Reply-To: <222991@nixpkgs.nixlore.dev>
References: <222991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222991#issuecomment-1484132729
X-GitHub-Login: bashfulrobot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there, I will try this out. 

My repo is located [here](https://github.com/bashfulrobot/nixos). I just added the code suggested, which can be seen [here](https://github.com/bashfulrobot/nixos/blob/main/configs/programs/1password.nix).

I am not sure why, (have to step out), but it is complaining of:

```
error: The option `home-manager.users.dustin.programs._1password' does not exist. Definition values:
       - In `/nix/store/4andacf3b8sgk7qq59fz8xmrax3p0fkj-source/configs/programs/1password.nix':
           {
             enable = true;
           }
```

But I am sure that is just my code and will troubleshoot it when I get back to a computer. 👍
