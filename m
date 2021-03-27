From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: use perl.withPackages when possible
Date: Sat, 27 Mar 2021 15:48:44 +0000
Message-ID: <114297.c808752189@nixpkgs.nixlore.dev>
In-Reply-To: <114297@nixpkgs.nixlore.dev>
References: <114297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114297#issuecomment-808752189
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of the packeges have been reviewed. I'm running now some basic NixOS tests but the changes should be ok.
Two questions before merging:

1. what's the EditorConfig check and why is it failing?
2. considering the numebr of rebuilds, staging or master?
