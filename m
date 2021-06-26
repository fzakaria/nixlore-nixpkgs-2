From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] pythonPackages.certifi: does not support python2
Date: Sat, 26 Jun 2021 06:48:58 +0000
Message-ID: <127563.c868958142@nixpkgs.nixlore.dev>
In-Reply-To: <127563@nixpkgs.nixlore.dev>
References: <127563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127563#issuecomment-868958142
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello. I'm trying to switch from nixos 20.09 to 21.05 but I can't:

```error: certifi-2021.05.30 not supported for interpreter python2.7```

Tried removing all suspicious packages (including nixops) from configuration.nix but still I can't find which one is still using certifi. What should I do?

Thanks.
