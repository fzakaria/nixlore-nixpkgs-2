From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue for Qt/KDE issues on 20.09
Date: Fri, 20 Nov 2020 09:03:35 +0000
Message-ID: <102340.c731039495@nixpkgs.nixlore.dev>
In-Reply-To: <102340@nixpkgs.nixlore.dev>
References: <102340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102340#issuecomment-731039495
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar Indeed, when I disable kmymoney, it works (thanks for pointing that out). Would it be possible to merge quickly that branch? I tried again today and I still can't build kmymoney. Also, I'm a bit surprised, isn't Hydra supposed to detect and report automatically these build failures?
