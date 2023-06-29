From: "Dessix" <Dessix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages_12_2.cudatoolkit: init at 12.2.0
Date: Thu, 29 Jun 2023 17:53:39 +0000
Message-ID: <240457.c1613586007@nixpkgs.nixlore.dev>
In-Reply-To: <240457@nixpkgs.nixlore.dev>
References: <240457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240457#issuecomment-1613586007
X-GitHub-Login: Dessix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge 
> > As for the hash failures on manifest-referenced content, I have no idea.
> 
> Let's wait for upstream to comment

Interestingly, the md5 for that file *does* match (`b3b07d9b0b874c09a0cafadfc32b8760`), but the sha256 does not. I wonder how that happened.
