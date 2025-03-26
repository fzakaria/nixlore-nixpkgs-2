From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rootless podman unable to find OCI runtime
Date: Wed, 26 Mar 2025 14:03:18 +0000
Message-ID: <226849.c2754533659@nixpkgs.nixlore.dev>
In-Reply-To: <226849@nixpkgs.nixlore.dev>
References: <226849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226849#issuecomment-2754533659
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
systemctl --user status podman.socket
systemctl --user status podman.service
```
