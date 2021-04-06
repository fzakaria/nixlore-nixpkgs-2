From: "bratorange" <bratorange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antsimulator: init at 1.2
Date: Tue, 06 Apr 2021 08:07:54 +0000
Message-ID: <118636.c813920573@nixpkgs.nixlore.dev>
In-Reply-To: <118636@nixpkgs.nixlore.dev>
References: <118636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118636#issuecomment-813920573
X-GitHub-Login: bratorange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The sim started built and started without problems. This was stdout. Dont know if it is supposed to be like this.

```
Failed to load image "res/ant_2.png". Reason: Unable to open file
Failed to load image "res/marker.png". Reason: Unable to open file
Couldn't find 'conf.txt', loading default
Failed to load image "res/circle.png". Reason: Unable to open file
```

And the sim didnt automaticly update when changing window size. But thats propably intendet.
