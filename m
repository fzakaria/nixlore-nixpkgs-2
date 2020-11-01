From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [20.09] kdeApplications: Use latest qt515 by default
Date: Sun, 01 Nov 2020 17:23:40 +0000
Message-ID: <102347.c720122451@nixpkgs.nixlore.dev>
In-Reply-To: <102347@nixpkgs.nixlore.dev>
References: <102347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102347#issuecomment-720122451
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh Indeed, I do have kdenlive! I just disabled it, and I'll try the kdenlive fix after. Meanwhile, I got another issue:

```
Package ‘qtwebkit-5.212.0-alpha4’ in /nix/store/3xbc4j5k2qlhlw2wy5jbw2qfrhc6daca-source/pkgs/development/libraries/qt-5/qtModule.nix:54 is marked as broken, refusing to evaluate.
```
