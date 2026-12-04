Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=219.87.157.213
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796366762;
	b=y8J2yAby9L8m2CGN9mYJT6iUIX2nXZcO97O4iOjG3b68x+JRtUZScnldoP/52VjHR1Jv
	 /T/j3awqY3mHRQq60EFt89VZ7zN5vVe5p1239vl3CGHE9iQDHluHT4TefR9zZJ6jk4tLs
	 +VrJzvLGhhwhBGCNKeBf9WoeH5zrBb0MglvCoxpD/x3QAoXuBRjffs7QSTbINc0mvJDfd
	 aaUCEKTQ/wDKBCt39/oto1w78trqbNFK3/GQ3WHZZqNBLUXCLHcJ4rpTKvnm7TrAbiflC
	 A/p+b7XImF+d668FnTnSUpNLm6I/bQpM7KfMSu1Z8dfWuP6aB2Jc19s21JTpijaHiOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366762;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-MAIL;
	bh=5H4tNqXDIwn+o7EJuIWUnrRjT0PQhO3gAWJrkjGMfDY=;
	b=H8Sm5kYeKIza3jlG7YEyGfkSTIup+lhA6nl12xjQVI3JVO1KpsWqvJtR6fbOWfaIgL4U
	 SrteH8tcLmMIucFtwwnoqaymwvszXnPE8epCAxHvYIrOLLUgs1csN5KHyfpoXUzN5Kd6o
	 jyXb2Ckhd7nw2TpKvVgH1JXPoWUzcpn0td0XSdG/jiAWjebphcQsGmBMTJFgyXf2rSGqo
	 n67LUTF41GfSPel4TgIlKtE7J7oUOH5O2dz0YIHB6qvldwNeKaqXkZ8l2cml1VeccZ6M4
	 Opl0BAwgVcGNMiOvS11GG8oGNFL37w1v1ZyBWzW/RrXRgfLj8RySipww76W7u+f26Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ite.com.tw;
	spf=pass smtp.mailfrom=ite.com.tw;
	dkim=pass header.d=ite.com.tw header.i=@ite.com.tw header.a=rsa-sha256 header.s=dkim header.b=ahqaEvqH;
	arc=none smtp.remote-ip=219.87.157.213
Received: from ironport.ite.com.tw (unknown [219.87.157.213])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9460F606A68C;
	Fri,  4 Dec 2026 06:46:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9460F606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ite.com.tw
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ite.com.tw
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ite.com.tw header.i=@ite.com.tw header.a=rsa-sha256 header.s=dkim header.b=ahqaEvqH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=ite.com.tw; s=dkim;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=5H4tNqXDIwn+o7EJuIWUnrRjT0PQhO3gAWJrkjGMfDY=;
  b=ahqaEvqHt4gR+LL7r8h0fDAw+/fjgQ/xLr22kAqPs4wQ7att7oCYXLUD
   8wUB75eKCh67O7N7/iVuOrdVj1G3tQK5RjCAYC2sQWQ9udd8tw9POdIBX
   F03xzmyx3ut9Bg3S6P2q7a9OtevgIpMFvflEw+F55Vg3s7HODwajqvMZ3
   ZSWw9QWYVK8kr/lhQbhHeNIOoNHZFb80EsHnZSa1lJsfXSPtNP+kQ63Kt
   sJ9Pu7uK7Xr29huABMiZStn8rVkbajtR5kAY91QICyemcUrTPyscOQLx3
   qHuMTAM0C8b8oV225o7Pj6cd3DNSJas9mgqhDp52qUuJ/JE+yD7zBI7BZ
   A==;
X-CSE-ConnectionGUID: etlthvuoQLikd/caFB4ruw==
X-CSE-MsgGUID: SNmJ4gqbQ1etKcGbpGf5FA==
Received: from unknown (HELO mse.ite.com.tw) ([192.168.35.30])
  by ironport.ite.com.tw with ESMTP; 04 Dec 2026 14:45:53 +0800
Received: from jiraproxy.ite.com.tw (jira.internal.ite.com.tw [192.168.35.200])
	by mse.ite.com.tw with ESMTP id 6B46jigk092254;
	Fri, 4 Dec 2026 14:45:44 +0800 (+08)
	(envelope-from ite_pd@ite.com.tw)
Received: from [127.0.1.1] (ITE01791W10.internal.ite.com.tw [192.168.37.107])
	by jiraproxy.ite.com.tw (Postfix) with ESMTP id 42A822D5D;
	Fri,  4 Dec 2026 14:45:44 +0800 (CST)
From: Amber Kao <ite_pd@ite.com.tw>
Date: Fri, 04 Dec 2026 14:46:28 +0800
Subject: [PATCH v4 4/4] usb: typec: ucsi: itepd: Add Amber Kao as module
 author
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-ucsi-itepd-it527x-v4-4-0aa4ee23c790@ite.com.tw>
References: <20261204-ucsi-itepd-it527x-v4-0-0aa4ee23c790@ite.com.tw>
In-Reply-To: <20261204-ucsi-itepd-it527x-v4-0-0aa4ee23c790@ite.com.tw>
To: Amber Kao <amber.kao@ite.com.tw>, Jeson Yang <jeson.yang@ite.com.tw>,
        Yaode Fang <Yaode.Fang@ite.com.tw>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Amber Kao <ite_pd@ite.com.tw>
X-Mailer: b4 0.15.2
X-MAIL:mse.ite.com.tw 6B46jigk092254

Amber Kao co-develops and maintains this driver. Add her as module
author.

Signed-off-by: Amber Kao <ite_pd@ite.com.tw>
---
 drivers/usb/typec/ucsi/ucsi_itepd.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/usb/typec/ucsi/ucsi_itepd.c b/drivers/usb/typec/ucsi/ucsi_itepd.c
index d3938e7c3cbd..ba04e2d602be 100644
--- a/drivers/usb/typec/ucsi/ucsi_itepd.c
+++ b/drivers/usb/typec/ucsi/ucsi_itepd.c
@@ -763,5 +763,6 @@ static struct i2c_driver itepd_driver = {
 module_i2c_driver(itepd_driver);
 
 MODULE_AUTHOR("Jeson Yang <jeson.yang@ite.com.tw>");
+MODULE_AUTHOR("Amber Kao <ite_pd@ite.com.tw>");
 MODULE_DESCRIPTION("UCSI driver for ITE IT885x/IT527x Type-C PD controllers");
 MODULE_LICENSE("GPL");

-- 
2.53.0

