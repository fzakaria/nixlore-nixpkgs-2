From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mongodb 4.2 does not start correctly (with unifi-controller)
Date: Mon, 17 Apr 2023 18:45:43 +0000
Message-ID: <224201.c1511903200@nixpkgs.nixlore.dev>
In-Reply-To: <224201@nixpkgs.nixlore.dev>
References: <224201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224201#issuecomment-1511903200
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if that is the problem then it's a bug in unifi. the unifi controller does not officially support anything newer than 3.6, and that went EOL two years ago. there's nothing we can reasonably do about that :/
