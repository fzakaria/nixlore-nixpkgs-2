From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imgproxy: 2.16.2 -> 2.16.3
Date: Sat, 10 Apr 2021 18:59:41 +0000
Message-ID: <119025.c817187679@nixpkgs.nixlore.dev>
In-Reply-To: <119025@nixpkgs.nixlore.dev>
References: <119025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119025#issuecomment-817187679
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this on Darwin together with the patch in https://github.com/NixOS/nixpkgs/pull/119072, and I can start the server and open `http://localhost:8080/`, so looks good. (Didn't test functionality beyond that.)
