From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_transformers_4.33.2_=E2=86=92_4.34.0?=
Date: Thu, 05 Oct 2023 15:36:48 +0000
Message-ID: <259167.c1749151250@nixpkgs.nixlore.dev>
In-Reply-To: <259167@nixpkgs.nixlore.dev>
References: <259167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259167#issuecomment-1749151250
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you look at the error message, its a 404 error.
The release tag format has changed. You will need to change the rev attribute to remove the python- prefix.
Does this make sense ?
