Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798304367;
	b=p+S6HxH/pjx5RlgR9vbnTLx6KMmPtKgUVkQXoQPpDL4F1H1+9FMyAi5u7kGGbMp1LQkb
	 MITTKblcfB4OpLxaMHLt9NFmlLkIRB0XtHdjE4jn2zWptFz/B9TS5AGb73orxhhp2Q/5C
	 SVuDXVEgXp9M5BH32KBd3yaZrYcpPnQ15qBQRiW35BN9ECyZuLxYJF09F51rXMfQecd8P
	 hImgrgF09SVI4TEEsnYdH8tgSKoKNjjO/rQ34IqP+SZ9D3F2/GluwGXGvMdHyg8TDY0uh
	 WByOP2hjq4s2lNdh/wV5m8LZI4d2+c1SheCKrJdn6LvY0GMXRT7aABRUS7QpzxnZbAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798304367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Dmw3fr76LEO+sadKyAbaipgyHxIVb0Bnp+cLHUvy1XY=;
	b=ulonkDbVYZ18snq6gZ60kEFy6wLpVh8M5DQewfgMrASr2/7ziaUbFOpNT4FQ8U++HKA6
	 3MAC4ELufanjRxmVxgKSsq81ti2mXZ8xf0f3N56ozvDSMFlWKH31b76f2IZ4FSn4Sn7p5
	 T4x0hmxMhkAMeKHoQ+Lm+S7VDJFxEFyI2tBTiQLZLypPqms+nsRVNbYdUzaxUxiUMIS3c
	 J/unmpa+W1tDPMosgqzn8uvVWuOB8/9QL2FFeAs9lH9s+g1H0igV5/mCZM9/vqoHLXeCD
	 KlG5GnVxE3e6MV9is5H7bybga7JTH6TcweFpXHili0b5xc8SYacu08mGXgmC/GaVvqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U2t0vbb2;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75A4A606A31A
	for <linux-usb@vger.kernel.org>; Sat, 26 Dec 2026 16:59:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75A4A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U2t0vbb2
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so2473167c88.1
        for <linux-usb@vger.kernel.org>; Sat, 26 Dec 2026 08:59:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798304366; x=1798909166; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dmw3fr76LEO+sadKyAbaipgyHxIVb0Bnp+cLHUvy1XY=;
        b=U2t0vbb220tPTBPQjlOsw41WQ27D2m8vHVxf7LHrFSwMD4k5d9S8gtUzcfdQGaovjN
         A45bXltRq81CpNnTd2bmEDoQpTvyZ1/29BS1iXAIA7EV8VX7C8rJa3263L9myJySrebQ
         qo+dlhnj3NaErxfHxP7/rKXJqKSpX8WDvaO39swuwMOZatqBPQFUi97w4mvMObcFCiS3
         8A27Yjj+ghBZwv6NxjOxmTeHnU1rQXxpW8MAKUREUYYFTkpxTayTsykx5SL78OPjcclV
         7xfvpYwfTbPJP7eYAXEGb/M9zmVopB6tM0MjPxY4BbgQM4RuBiwl3BkDyK/Ah7/Kr7qB
         NlpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798304366; x=1798909166;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dmw3fr76LEO+sadKyAbaipgyHxIVb0Bnp+cLHUvy1XY=;
        b=2VBVwVVEKq+PYUe4DjCTKAQZ/XHoaR3sljkI8EUP+ridbbGDnXrBXCILARLQb7K+38
         6aI0Hr/fHRKAz8yUATVfMOD+597uSD71erZmb5t9Aw78TXBZRXP8KG4OmJ2qhv4L2G+e
         kbAbvP3mimR/XHgB3QxZ9mohIZPjvmKQlmBk+QjOopj2PkOB9uakkoUN4yeVOMO4vwX+
         idQx7AWoRvWVhYLnHnhapHyuXKTfC0LBXk1Z+Gz9CTzDp4d0FrM2T0GQKfprEYIYDoR4
         eFA2Dv00/vKPv1cYGPyVaIMgK9ISYavPyDN15g0JFq3rwID02N2qOl5XDuPjeggQlry8
         NGgw==
X-Gm-Message-State: AB4q+uEaVkboUY6qnrEjK8tFj/Nl1Fw97HZSVOsOd6WdtkbCqO4Ajh3f
	UCOcY4/wv8IN+i1AzACq4HwKuZZYSKNICeQTAA3OPzHxBUI6f0H8fNdVXmmrMw==
X-Gm-Gg: AZFdTZfmPVt1vlW+5bHDAVvHsLhj2eVVnasas8jgQJgwXatJySOKPS8RC9Ov3aXWvZj
	FhK9SOT3gcsSkkG8sjDFE3o4+Wv2hQ+mVkCj3V4rSsEAVTvH5uENCO86Gi9KRi4baNt7wg6W5kn
	MvOOkNYAlHD1laWRhCuiivDfPAt/+h9EdrvcrSVLNpxK0IYny/118CRXit3G9JC3BHbLrqIfC1m
	v/PELcUoC+m2e9eKoij90IbxdMSP+BDu0X2+6dhGnEyE4f7Yb01YBHDp2tKsWR+94Vqi4/KjWcA
	lEQdLXHfYX72BEYlXQDquDSKY1NejqBTUjBtjKJsuTCp0zVHjU5PzlhzpWayb7/7/IR5yPhxIpu
	KhYM+0x/qMkoJUm+EzM5NuhhcwMb+TsrobCbK4+xpIM/1JCJRTWY1fMFIB3IsXtCepZhjoSaO8M
	RC6BgtwYOsQKgC7mcB26DIBfaX34r9OG6F2r8qq3TWMnWmQkt49D27WGG4KnB+wfL4CE0jjjEXk
	Hm0sTk17pJVs0QGjTVNlgsx90UqeXPDugs4MPgH47rTTizKL8C0SrNL75Q89l6ZWzotuM5ABwGK
	E2+7SuxjBG/5TOyeNDRpkzFyvGON+twhn/J3MRnLp0NjIUo4ehnr0DdbpiaMTcxw+1eS7sQvtmN
	o6lNa8WRBMR0xyFOmBaTpDPMZtb5LjzD9CRzt/xxLOB7RN0dRmrFzqzdYwKWKY0rgae/j8Q==
X-Received: by 2002:a05:7022:b151:20b0:1c1:56af:d37a with SMTP id a92af1059eb24-1c9b75ff024mr12959126c88.11.1798304366326;
        Sat, 26 Dec 2026 08:59:26 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:550c:e6fd:8f14:e269])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18dd03sm69912860c88.5.2026.12.26.08.59.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 08:59:25 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: linux-usb@vger.kernel.org
Cc: Aryan Sinha <sinha.aryan03@gmail.com>,
	Chunfeng Yun <chunfeng.yun@mediatek.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH] usb: mtu3: Fix unterminated strings in debugfs writes
Date: Sat, 26 Dec 2026 22:27:09 +0530
Message-ID: <20261226165919.2901-1-sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

mtu3_probe_write() and ssusb_vbus_write() funnctions copy the user data to a buffer
on the stack and then parses it as an string, but nothing adds the NUL
terminator. Depending on what is it on the stack, a valid value can get
rejected or read wrong.

hence to fix this issue, lets zero the buffers, the copy already leaves the last byte alone.

Fixes: ae07809255d3 ("usb: mtu3: add debugfs interface files")
Fixes: 4aab6ad24a10 ("usb: mtu3: move vbus and mode debugfs interfaces into mtu3_debugfs.c")
Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
---
 drivers/usb/mtu3/mtu3_debugfs.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/mtu3/mtu3_debugfs.c b/drivers/usb/mtu3/mtu3_debugfs.c
index 165161423..def1b7dc6 100644
--- a/drivers/usb/mtu3/mtu3_debugfs.c
+++ b/drivers/usb/mtu3/mtu3_debugfs.c
@@ -300,7 +300,7 @@ static ssize_t mtu3_probe_write(struct file *file, const char __user *ubuf,
 	struct seq_file *sf = file->private_data;
 	struct mtu3 *mtu = sf->private;
 	const struct debugfs_reg32 *regs = debugfs_get_aux(file);
-	char buf[32];
+	char buf[32] = {};
 	u32 val;
 
 	if (copy_from_user(&buf, ubuf, min_t(size_t, sizeof(buf) - 1, count)))
@@ -470,7 +470,7 @@ static ssize_t ssusb_vbus_write(struct file *file, const char __user *ubuf,
 	struct seq_file *sf = file->private_data;
 	struct ssusb_mtk *ssusb = sf->private;
 	struct otg_switch_mtk *otg_sx = &ssusb->otg_switch;
-	char buf[16];
+	char buf[16] = {};
 	bool enable;
 
 	if (copy_from_user(&buf, ubuf, min_t(size_t, sizeof(buf) - 1, count)))
-- 
2.46.0

