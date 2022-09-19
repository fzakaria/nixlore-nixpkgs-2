From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: security.acme.certs fails to renew certs if email has changed.
Date: Mon, 19 Sep 2022 00:27:38 +0000
Message-ID: <190493.c1250423099@nixpkgs.nixlore.dev>
In-Reply-To: <190493@nixpkgs.nixlore.dev>
References: <190493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190493#issuecomment-1250423099
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I saw the new check and it is probably good enough. It would be nice if there was an official interface for if an account is registered but checking for the file should be good enough.
