From: "laalsaas" <laalsaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Changing Manual text is awkward
Date: Tue, 07 Feb 2023 05:30:01 +0000
Message-ID: <214989.c1420223220@nixpkgs.nixlore.dev>
In-Reply-To: <214989@nixpkgs.nixlore.dev>
References: <214989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214989#issuecomment-1420223220
X-GitHub-Login: laalsaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the docs are currently in a migration process (xml -> md). That's why you currently have to run `md-to-db.sh`, everytime you update the docs. this won't be necessary soon(tm) when migration is complete (someone told me it's planned before 23.05), and for this time period it's an acceptable workaround.
