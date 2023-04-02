From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-teleport: init at 0.6.5
Date: Sun, 02 Apr 2023 18:41:06 +0000
Message-ID: <223953.c1493411870@nixpkgs.nixlore.dev>
In-Reply-To: <223953@nixpkgs.nixlore.dev>
References: <223953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223953#issuecomment-1493411870
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So a random thought I just had; Would it be possible to have an `openFirewall` option in this? There's no predefined port but one can specify one, and you need to open the firewall for it to work.

FWIW I have been using this for a couple days and it's working flawlessly. 
![image](https://user-images.githubusercontent.com/3945538/229372549-08071aff-b983-4792-9f03-a4d13c27f993.png)
