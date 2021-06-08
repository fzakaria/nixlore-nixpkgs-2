From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Bind mount for /etc/resolv.conf fails often
Date: Tue, 08 Jun 2021 18:09:45 +0000
Message-ID: <126234.c856984129@nixpkgs.nixlore.dev>
In-Reply-To: <126234@nixpkgs.nixlore.dev>
References: <126234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126234#issuecomment-856984129
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is probably a bwrap issue. I would report upstream https://github.com/containers/bubblewrap
