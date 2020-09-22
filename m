From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tensorflow v2 fails to build
Date: Tue, 22 Sep 2020 16:24:12 +0000
Message-ID: <90025.c696831267@nixpkgs.nixlore.dev>
In-Reply-To: <90025@nixpkgs.nixlore.dev>
References: <90025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90025#issuecomment-696831267
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that a C++ compilation error occurs, which might require a patch or possibly a bigger undertaking

Another thing to consider is to see if upstream has released an update, since they probably will also be upgrading
