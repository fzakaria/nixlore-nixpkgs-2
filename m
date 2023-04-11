From: "pmarreck" <pmarreck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fluffychat failed to build
Date: Tue, 11 Apr 2023 20:14:37 +0000
Message-ID: <196803.c1504033910@nixpkgs.nixlore.dev>
In-Reply-To: <196803@nixpkgs.nixlore.dev>
References: <196803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196803#issuecomment-1504033910
X-GitHub-Login: pmarreck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, works now after forcing my channels to update manually (which I thought `sudo nixos-rebuild switch --upgrade` included as part of its process, but was I mistaken there? Perhaps it only updates the main channel?)

Sorry about the confusion
