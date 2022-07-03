From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitqlient: 1.4.3 -> 1.5.0
Date: Sun, 03 Jul 2022 23:04:07 +0000
Message-ID: <179616.c1173187691@nixpkgs.nixlore.dev>
In-Reply-To: <179616@nixpkgs.nixlore.dev>
References: <179616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179616#issuecomment-1173187691
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![image](https://user-images.githubusercontent.com/5861043/177060086-a95a4aa7-3b7b-4ba8-b56c-d90ac7bcd1ec.png)

Hash is mismatching again. (Tested on a new host. I moved computers.) Maybe it is because of 'fetchSubmodules := true;'. Is that really required? (I haven't tested. Just reporting the output of `nixpkgs-review`.) I'm not sure why it shows this way to me in two different hosts. I'll have a new look into this when I'm free.
