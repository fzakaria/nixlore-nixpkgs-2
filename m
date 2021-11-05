From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anup: fix build on darwin
Date: Fri, 05 Nov 2021 22:22:27 +0000
Message-ID: <144685.c962255708@nixpkgs.nixlore.dev>
In-Reply-To: <144685@nixpkgs.nixlore.dev>
References: <144685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144685#issuecomment-962255708
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@siraben do you have the sandbox enabled on this machine? This isn't the first rust package where you've received this mysterious SIGABRT that others can't replicate.

Builds and works for me, macos 10.15
