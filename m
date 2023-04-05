From: "yswtrue" <yswtrue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apptainer Cannot open pixbuf loader module file
Date: Wed, 05 Apr 2023 16:31:36 +0000
Message-ID: <224828.c1497788636@nixpkgs.nixlore.dev>
In-Reply-To: <224828@nixpkgs.nixlore.dev>
References: <224828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224828#issuecomment-1497788636
X-GitHub-Login: yswtrue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,
  This is the build source [r2.yswtrue.com/apptainer.tar.gz](r2.yswtrue.com/apptainer.tar.gz). And I build with `build wechat-web-devtools.sif wechat-web-devtools.def` and run with `apptainer exec -B /run wechat-web-devtools.sif /opt/apps/github.cytle.wechat-web-devtools/files/bin/wechat-devtools`
and then click the `import`
![image](https://user-images.githubusercontent.com/1270490/230145149-3d59942c-2990-4d60-93f1-d001dc6f6bee.png)
then the app will crash.
