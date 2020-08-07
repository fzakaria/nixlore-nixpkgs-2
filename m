From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't change display resolution in Virtualbox
Date: Fri, 07 Aug 2020 18:35:45 +0000
Message-ID: <92356.c670653441@nixpkgs.nixlore.dev>
In-Reply-To: <92356@nixpkgs.nixlore.dev>
References: <92356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92356#issuecomment-670653441
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the same thing on a macOS host. I think it may be from using VBoxVGA instead of VMSVGA for the .ova.
