From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python package name normalization
Date: Tue, 04 Aug 2020 20:08:05 +0000
Message-ID: <94629.c668799873@nixpkgs.nixlore.dev>
In-Reply-To: <94629@nixpkgs.nixlore.dev>
References: <94629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94629#issuecomment-668799873
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was just going to some batches where I did these manually. I don't think there's enough to justify a blanket `mapAttrs` operation to everything. Plus I would like to change the directory names to reflect normalized name as well
