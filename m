From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vector: 0.10.0 -> 0.11.0
Date: Mon, 11 Jan 2021 23:17:21 +0000
Message-ID: <107557.c758284893@nixpkgs.nixlore.dev>
In-Reply-To: <107557@nixpkgs.nixlore.dev>
References: <107557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107557#issuecomment-758284893
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SuperSandro2000 thanks for checking up on this.
> I don't know how to fix the eval error. I was hoping for some outside help.
> The problem is that there are two packages with the same name and different versions. The cargo vendor step done in nixpkgs doesn't like that.
> I don't mind just closing the PR if it's better to not leave it open.

Oh, didn't read the rest. I would create an issue how upstream wants to support cargo vendor.
