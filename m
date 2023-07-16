From: "GiggleSquid" <GiggleSquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Netclient: init at 0.20.3
Date: Sun, 16 Jul 2023 13:38:44 +0000
Message-ID: <243726.r1531745534@nixpkgs.nixlore.dev>
In-Reply-To: <243726@nixpkgs.nixlore.dev>
References: <243726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243726#pullrequestreview-1531745534
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good.
Confirm build on x86_64-linux

Commits and title should follow [contributing guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

Title should probably be
`netclient: init at 0.20.3`

Commits should probably be:
```
netclient: init at 0.20.3

deprecates netmaker-full since it's no longer needed
```

Maybe just squash
