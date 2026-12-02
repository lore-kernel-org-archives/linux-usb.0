Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200116;
	b=PNKhI3hg6iIlvLQcMMlPc/sbWAIm9iLrfAArS7X5r8mQNobKJRyORsP1RXj1V/kvE1yB
	 WEvGEgtkvP0nAqOL+SB9U9ewj8bVzhOFAP2MzBSXYq0buqO0pSvT4IjDNCzsoCRmWLcBm
	 q2Yldt/rkUEVKCSSygevyfkl8tILLjY/EkDGv8lUw4L6I6dShoM3aahCcf90pcr/+XMQj
	 ZaJJWr7otvPwQZi3M8bJwt8K5Dh1NJ1W84P9BJu0wwtUQLJVtZ/PeMGFDzszrSdFd1k96
	 b85TNsihCXaiRHLloJ3x5ZIkDwsqg6a9bob5y72HTUEFNlrNyG7/BCxwtLsPwu67iYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=31zPv5AiZEBECp06D8Qc76nA+WB9Yx0GCyZMlb5MX/U=;
	b=ScbbMbGAOFiIeaDA9eNU0/coSqoXh+/0CcHQ4B18mLFIQSjWLsyeBlfgrCQVjUfbVRy6
	 bG/BxKqh3oj3hf//XYiHWxkRBFKx0CgVD7OYE7O7g4zbhnnXC86VGta2eTdYvaM72udXb
	 IZkyCiaW6zWYm0P3L8MgcS8gFTKktTgK5vHwyyAMj6SrpZ5b69Dohq5Aq7Eaoz0yJpYj3
	 TnSNUa8E6RZscS2DDs+z9JYaGkYA0/KKm8Vh9zPIYVpVdcFtTmEQ8JpCAoYdsznOFO000
	 9oiEJf2jwWMNpTvQkWkyUFwwPwebC8TS2BOk3xKkJU114EIXsfw6DmUCX5w9v4foINA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GYiOZD4d;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97EF5606A325
	for <linux-usb@vger.kernel.org>; Wed,  2 Dec 2026 08:28:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97EF5606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GYiOZD4d
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5bbedcdbeso2778283c88.0
        for <linux-usb@vger.kernel.org>; Wed, 02 Dec 2026 00:28:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796200115; x=1796804915; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=31zPv5AiZEBECp06D8Qc76nA+WB9Yx0GCyZMlb5MX/U=;
        b=GYiOZD4dJ1jnb8a5q05wJYd3bUZZ3+EXL0ySEXxDWfBQbkga6Gy9gqOFaXKYaO/Njp
         4LZxEqLo4g5c92330sVMYS6R70tutF1egZFMRZdC65DNt5DNELXxTGGQfz7RyVTXbNSv
         f3NLoUDr2ENlQIzsGj4rrXnu/nnI1tmM1Uxa3ef5aJZo0V6ykMzXxpwCv0UhEPfTELGb
         4AEqSrblht09Kjhbn9XHevuiyVN4T5RFkTwhSBEYqfm8AKpl5onRC+SavRu5yZn4Wa29
         1zRJVsMZkrSwcZBqj72hYOyYOLLZwa/TZrL1vCfZpOg7/NJrPELPuClJMjsvOAD2DXq1
         p7nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796200115; x=1796804915;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=31zPv5AiZEBECp06D8Qc76nA+WB9Yx0GCyZMlb5MX/U=;
        b=DXI+iOE2AkCbQPR5Mlv83yW2hqb4u1B2prfms2HaxgkIFSXsWMTUmlb06ns50qb49n
         1uwXUJtXNX44z9FrxH9rKzUeLsqCbt40wMyRS1DDquMcz7o5qmGQLMaQSxjKDiIM+1hI
         r8VTL6btXuT28RFNtd78AwJipYbGtcHU2S0FnvA1dogL7GRWA/jbbvTOp7sh8Ii/2P4v
         VG5+IgE9KGm+cYP+ysf3DaLVy5z2zTYg2alUi3SJDxVcu9OF4ktbZ/MVoku3kbcP1REK
         JjZy6YH2NGqVFB1M20HRpsdRtJk6UZOqRvUKYnVEZqD/ELBFdeWA7ysgHP893UqBdGbo
         b79A==
X-Forwarded-Encrypted: i=1; AL+hErH0eL9EOycTMFKi42gFC1ErZ7E4Q+SN4FISckwAmdK62gIvTm8YPgR1cXh8+WlB1/H05KvGNdUvRe0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/hPeD/cL9GJkcTQN17e2FQS6EaXBFrb4nTBQX0c33/LEmhcJ4a
	JQ/OroH3rZuAlt05tBI88awlQBgkgCkoJxmQ0/L5Gc/xV2hS7eHu2857
X-Gm-Gg: AZFdTZfOsC4KXlTAgGeX7PPXQN4l+oAd2Hf09p08QDnySMi4GPjb8ocNCQbJb0ohsGE
	0LlfVDPao6I6CurJ4Cla9qIXoaA6jEMKUohgktDvzISo482DttYyv1djMUJqESGM8Ne3C+UyYRr
	dVL/ihsDRQugOpIzMjDUyIKXTdZ9/acCZkxhOH1OmUg3Ge9Mj5sH0vpBfiEehrTahAUV+fZOsjf
	BioorhByaKgfuV1ThRxsdx6r9RqZAPKe23YInmCJuSZS0FfOxHTerkQS3OPDmjIgMsgA+PTbYud
	BqThlGjXSnd1p2UOKl2QrU4lvVZA6DUvP6DJgri24cWq5n89pSbiGpdLjkoZvdBy4Jh1crkGPrT
	HXVL8gLJiP2yMYrey6Bu/7UnKnvsZEJOKQ4D69MKEjZNHQDS/BUXzcnA2y/f1G93bc5mkc0S7x3
	L/Kh12xaE8v6fP3O0t0zX8sgmAUhPJb9tc7+4xmQSKz5mr0+rRkXZyhKMgobg8185XyvBTLMiZk
	P6CQ4zbJDJfbduTcq1BRuLZY4TP2v4fvClHVB9fs5bQ6M1qNSoCPVseqTOcbFjlAS9wUw0eiV/P
	s9nkbld83KxTpg8FqJo+CwqXpx153hnLjVYF909e5u5Ts4ktVOwINpCCd3YK5kdq
X-Received: by 2002:a05:701b:42d4:20b0:15c:1679:1cc7 with SMTP id a92af1059eb24-1b556903393mr41283480c88.37.1796200114499;
        Wed, 02 Dec 2026 00:28:34 -0800 (PST)
Received: from prasanth.alps.lineo.co.jp (vpn1.lineo.co.jp. [203.141.200.204])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55681301asm91558185c88.8.2026.12.02.00.28.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:28:34 -0800 (PST)
From: Prasanth R <ragaprasanth@gmail.com>
To: Peter Chen <peter.chen@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	linux-usb@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Prasanth R <ragaprasanth@gmail.com>
Subject: [PATCH] usb: chipidea: ci_hdrc_imx: link to usbmisc to fix NULL deref on unbind
Date: Wed,  2 Dec 2026 17:28:20 +0900
Message-Id: <20261202082820.3764321-1-ragaprasanth@gmail.com>
X-Mailer: git-send-email 2.34.1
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

ci_hdrc_imx uses the usbmisc driver data in suspend and resume, but
nothing keeps usbmisc bound. After usbmisc is unbound, its driver data
is NULL and the next resume crashes. On the i.MX6Q SABRE-SD, with the
USB host port runtime suspended:

  echo 2184800.usbmisc > /sys/bus/platform/drivers/usbmisc_imx/unbind
  echo 2184200.usb > /sys/bus/platform/drivers/imx_usb/unbind

  BUG: KASAN: null-ptr-deref in imx_usbmisc_resume+0x34/0x2b4
  Read of size 4 at addr 0000000c

Add a device link from the controller to usbmisc, so unbinding usbmisc
unbinds the controller first.

Fixes: e14db48dfcf3 ("usb: chipidea: imx: add runtime power management support")

Signed-off-by: Prasanth R <prasanth.r@lineo.co.jp>
---
Tested on the i.MX6Q SABRE-SD with KASAN: no crash after the fix,
and both USB ports bind again after usbmisc is bound again.
Suspend to RAM and resume still work.

I used an AI assistant (Claude) to find this and write the change.

 drivers/usb/chipidea/ci_hdrc_imx.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/usb/chipidea/ci_hdrc_imx.c b/drivers/usb/chipidea/ci_hdrc_imx.c
index 282314eea..af5485e1d 100644
--- a/drivers/usb/chipidea/ci_hdrc_imx.c
+++ b/drivers/usb/chipidea/ci_hdrc_imx.c
@@ -170,6 +170,12 @@ static struct imx_usbmisc_data *usbmisc_get_init_data(struct device *dev)
 	}
 	data->dev = &misc_pdev->dev;
 
+	/* Keep usbmisc bound while this controller uses it */
+	if (!device_link_add(dev, &misc_pdev->dev, DL_FLAG_AUTOREMOVE_CONSUMER)) {
+		put_device(&misc_pdev->dev);
+		return ERR_PTR(-EINVAL);
+	}
+
 	/*
 	 * Check the various over current related properties. If over current
 	 * detection is disabled we're not interested in the polarity.
-- 
2.34.1

