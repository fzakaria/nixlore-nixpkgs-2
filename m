From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keycloak service cannot enable/install
Date: Thu, 12 Aug 2021 07:15:30 +0000
Message-ID: <132621.c897405631@nixpkgs.nixlore.dev>
In-Reply-To: <132621@nixpkgs.nixlore.dev>
References: <132621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132621#issuecomment-897405631
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only thing I can think of causing this issue is the password. If it contains special characters, can you try generating a new one without any in it?
