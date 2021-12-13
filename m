From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jigasi: init at 1.1-311-g3de47d0 + module
Date: Mon, 13 Dec 2021 10:14:23 +0000
Message-ID: <137003.c992308712@nixpkgs.nixlore.dev>
In-Reply-To: <137003@nixpkgs.nixlore.dev>
References: <137003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137003#issuecomment-992308712
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, it seems I have figured out how to bring the dial-in feature to work. I have tested the PR with a self-hosted Asterisk connected to my SIP Trunk. Each participant was able to hear each other.

![2021-12-13T10:48:05+01:00-yunix](https://user-images.githubusercontent.com/73759599/145793812-0627f87f-52ab-4fb4-9d42-fcaa24d3d662.png)


Looking forward to see this tested by someone else to confirm that my packaging is working as intended.
