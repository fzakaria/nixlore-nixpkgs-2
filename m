From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: moodle: phpfpm times out
Date: Mon, 09 Nov 2020 13:27:47 +0000
Message-ID: <103187.c724012698@nixpkgs.nixlore.dev>
In-Reply-To: <103187@nixpkgs.nixlore.dev>
References: <103187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103187#issuecomment-724012698
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the mysql log I can see this error:
~~~
[Warning] Aborted connection 765 to db: 'moodle' user: 'moodle' host: 'localhost' (Got an error reading communication packets)
~~~
