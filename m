From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] edukai: init at 4.0/edusong: init at 1.0/eduli: init at 3.0
Date: Thu, 30 Jul 2020 15:50:52 +0000
Message-ID: <93232.c666478905@nixpkgs.nixlore.dev>
In-Reply-To: <93232@nixpkgs.nixlore.dev>
References: <93232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93232#issuecomment-666478905
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to connect to a homepage of the packages I get

> Secure Connection Failed
>
> An error occurred during a connection to language.moe.gov.tw. Cannot communicate securely with peer: no common encryption algorithm(s).
>
> Error code: SSL_ERROR_NO_CYPHER_OVERLAP

So I propose to use HTTP instead of HTTPS for these links instead (both for the homepage and the download URL)
