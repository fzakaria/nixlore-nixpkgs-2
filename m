From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glaxnimate
Date: Mon, 09 Jan 2023 18:33:38 +0000
Message-ID: <208707.c1376093031@nixpkgs.nixlore.dev>
In-Reply-To: <208707@nixpkgs.nixlore.dev>
References: <208707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208707#issuecomment-1376093031
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh very true… I just tried by doing
```
$ mkdir /tmp/home
$ export HOME=/tmp/home
$ nix run github:NixOs/nixpkgs/0c9aadc8eff6daaa5149d2df9e6c49baaf44161c#kdenlive
```
![image](https://user-images.githubusercontent.com/2164118/211380665-4985ba84-5aca-44bf-b90c-0da52e9a1e5b.png)

I created an issue here https://github.com/NixOS/nixpkgs/issues/209923
