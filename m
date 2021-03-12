From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09] nixos/acme regression: chown: Operation not permitted
Date: Fri, 12 Mar 2021 18:11:15 +0000
Message-ID: <115976.c797665583@nixpkgs.nixlore.dev>
In-Reply-To: <115976@nixpkgs.nixlore.dev>
References: <115976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115976#issuecomment-797665583
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From an end-user perspective, I wonder why the data migration isn't happening automatically. Why cannot NixOS run the needed command as root? Is there risk of data loss?
