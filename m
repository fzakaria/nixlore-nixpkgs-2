From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Wed, 05 May 2021 08:51:05 +0000
Message-ID: <109561.c832525073@nixpkgs.nixlore.dev>
In-Reply-To: <109561@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#issuecomment-832525073
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah tests would be ideal, but not required imo.

They are not required but it seems like in this case it would have been rather easy to copy them from Synapse's.

> But I think at some point the potential risk of losing a valuable contributor just because of PR's being reviewed for too long over-weighs the benefits.

 100% agreed

> FWIW I think this is a valuable module as-is as it makes matrix homeserver hosting much more accessible

For sure! If only dendrite supported push notifications (not for me, but for those who use crippled phones).
