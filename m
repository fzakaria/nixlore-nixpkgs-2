From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pybind11: drop
Date: Tue, 18 May 2021 07:50:05 +0000
Message-ID: <123008.c842941673@nixpkgs.nixlore.dev>
In-Reply-To: <123008@nixpkgs.nixlore.dev>
References: <123008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123008#issuecomment-842941673
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's make sure no one started using the top-level attribute in the meantime:

@ofborg eval pybind11
