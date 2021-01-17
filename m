From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.roombapy: init at 1.6.2-1
Date: Sun, 17 Jan 2021 16:24:52 +0000
Message-ID: <109642.c761838667@nixpkgs.nixlore.dev>
In-Reply-To: <109642@nixpkgs.nixlore.dev>
References: <109642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109642#issuecomment-761838667
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a Home Assistant dependency. Please run

```bash
./pkgs/servers/home-assistant/parse-requirements.py
```

and add the changes in an additional commit. Thanks
