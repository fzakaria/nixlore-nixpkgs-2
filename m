From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clippy: fix on darwin
Date: Mon, 20 Feb 2023 06:19:47 +0000
Message-ID: <216747.c1436396138@nixpkgs.nixlore.dev>
In-Reply-To: <216747@nixpkgs.nixlore.dev>
References: <216747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216747#issuecomment-1436396138
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to add a version test to prevent future runtime issues, but I don't have a chance to do that right now. Since this will definitely start blocking more people as they start to update their inputs (I've already seen one person run into this), I'm going to merge this now and do that later.
