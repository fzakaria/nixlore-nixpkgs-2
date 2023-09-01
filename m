From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Fri, 01 Sep 2023 07:24:46 +0000
Message-ID: <251687.c1702293969@nixpkgs.nixlore.dev>
In-Reply-To: <251687@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#issuecomment-1702293969
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TL;DR: it works!

I upgraded my instance from 4.11 to what this PR provides (5.4). Instance is running fine, and documents were conserved.
However, I got messages akin to "This document has been upgraded. Edit is not possible until a registered user opens it" (or alike, I didn't think of writing it down!), forcing me to create a user to be able to edit existing "anonymous" documents.
