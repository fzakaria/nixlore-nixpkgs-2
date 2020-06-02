From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: timeshift (System restore tool for Linux)
Date: Tue, 02 Jun 2020 10:35:01 +0000
Message-ID: <89348.c637449643@nixpkgs.nixlore.dev>
In-Reply-To: <89348@nixpkgs.nixlore.dev>
References: <89348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89348#issuecomment-637449643
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Not sure if snapshots are important for NixOS

from their readme:

>It is designed to protect only system files and settings. User files such as documents, pictures and music are excluded.

that is not really usefull since nixos already allows rollbacks
