From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] php80: init at 8.0.0
Date: Thu, 26 Nov 2020 12:25:18 +0000
Message-ID: <104159.c734269151@nixpkgs.nixlore.dev>
In-Reply-To: <104159@nixpkgs.nixlore.dev>
References: <104159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104159#issuecomment-734269151
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I have built 8.0.0 and included the Build Fix for Opcache from https://github.com/php/php-src/commit/4633e70ab1d03cbbfdb166a3c1912d2277c02882 ( I guess will be released with 8.0.1)

@etu I have no glue how to remove json only in php80 attribute 🙈 . Can you help me here?
