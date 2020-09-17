From: "demyanrogozhin" <demyanrogozhin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencl-info: fix build
Date: Thu, 17 Sep 2020 08:40:33 +0000
Message-ID: <98054.c694088020@nixpkgs.nixlore.dev>
In-Reply-To: <98054@nixpkgs.nixlore.dev>
References: <98054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98054#issuecomment-694088020
X-GitHub-Login: demyanrogozhin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danieldk `ethash` and `ethminer` depends on `opencl-info`, but also first builds well w/o `opencl-info` dependency and second marked as broken.
