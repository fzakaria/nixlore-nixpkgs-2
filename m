From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] ant: 1.10.8 -> 1.10.9
Date: Sat, 07 Nov 2020 01:43:57 +0000
Message-ID: <102835.r525580033@nixpkgs.nixlore.dev>
In-Reply-To: <102835@nixpkgs.nixlore.dev>
References: <102835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102835#pullrequestreview-525580033
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/102835
2 packages marked as broken and skipped:
junit junixsocket

1 package failed to build:
processing

87 packages built:
DisnixWebService abcl adapta-gtk-theme ant arduino arduino-core areca asciidoc-full asciidoc-full-with-plugins atlassian-confluence axis2 axoloti baresip btrbk buck ccache ccacheStdenv ccacheWrapper chrome-gnome-shell clevis disorderfs fop freemind freenet freetts gcs gephi gnome3.gnome-control-center gnome3.gnome-session gnome3.gnome-shell gnome3.gnome-terminal gnome3.gnome-tweaks gnome3.pomodoro gnomeExtensions.gsconnect gnomeExtensions.night-theme-switcher hdfview herbstluftwm hydraAntLogger i2p ili2c ino jameica jasmin java-service-wrapper javaCup javaPackages.jogl_2_3_2 jboss_mysql_jdbc jdepend jedit jing jitsi jugglinglab knightos-kimg knightos-mkrom libreoffice libreoffice-fresh libreoffice-fresh-unwrapped libreoffice-qt libreoffice-unwrapped liquibase luksmeta martyr mkgmap mysql_jdbc odpdown pantheon.elementary-session-settings polymake projectlibre rabbitmq-java-client rhino rstudio rstudioWrapper squirrel-sql sweethome3d.application sweethome3d.furniture-editor sweethome3d.textures-editor tang teensyduino tlaplus tomcat_mysql_jdbc udiskie unoconv vuze webbrowser xmloscopy xtreemfs zap
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
