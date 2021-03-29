From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: diesel-cli is out-of-date
Date: Mon, 29 Mar 2021 16:44:10 +0000
Message-ID: <117899.c809534794@nixpkgs.nixlore.dev>
In-Reply-To: <117899@nixpkgs.nixlore.dev>
References: <117899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117899#issuecomment-809534794
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like building barrel support requires choosing just one backend? "Important: you can only select one (1) backend with diesel. Whichever you select will determine the migration files that are generated later." https://github.com/rust-db/barrel/blob/master/guides/diesel-setup.md
