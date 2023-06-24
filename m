From: "devpikachu" <devpikachu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muon-ssh: init at 2.2.0
Date: Sat, 24 Jun 2023 13:12:40 +0000
Message-ID: <238448.c1605483017@nixpkgs.nixlore.dev>
In-Reply-To: <238448@nixpkgs.nixlore.dev>
References: <238448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238448#issuecomment-1605483017
X-GitHub-Login: devpikachu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could this be built from source instead? :)

Done! :D ~Depends on https://github.com/NixOS/nixpkgs/pull/239567~

**EDIT:** The patch also patches the version, as for some reason the tag (2.2.0) doesn't match the `pom.xml` version.
