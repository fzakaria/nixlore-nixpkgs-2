From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] obs-studio-plugins: normalized names and folders
Date: Fri, 22 Jul 2022 00:11:34 +0000
Message-ID: <182401.c1192047903@nixpkgs.nixlore.dev>
In-Reply-To: <182401@nixpkgs.nixlore.dev>
References: <182401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182401#issuecomment-1192047903
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * obs-studio-plugins.ndi

It fails because it is `unfree` and it needs to manually download a file. Try to build it yourself in isolation and see.
