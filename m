Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=219.87.157.213
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796366761;
	b=k3m4XDBkbkKvdjeEKtWtbbYk2VOLAsQ40g9UKXK/BIVmFt7GK80pDmdS4Wm+zqRmzadZ
	 P+VTLirDOIshYOEobOdzpgAkEVoYq4aq2Lp9hCNU0NlPolhMhOmo8b5WP15Y5V8c3ee9y
	 6zLA4X2AA8P9POP5inEsweCsZfGjJkP8hGbxFwpICgV7ocnYo9Uopx9gFCeE+yXfmE0u7
	 +O8rnl6O6Qt02iQ9UukBwysY1SWF4Uaj5x2fLBvv9J11QqtvcqDw+WNsSWBo6kNUwsuLb
	 ffQn4Sy3aUFUteGDdqt/zRMBwMCNBUAdyeeFI23w+lIJAIn8gKzYFRq05BDS4oLc4sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366761;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-MAIL;
	bh=Nn0a/JbpSWoW1ChHgV+trqgneL23Xr7UBwh9czpyl8A=;
	b=eW4UOeKzuhG4bbBZ/Ed7PM2aQaAHK5LfghPVQFCeIxcAnHirbywWJttzvgzRFfTb7tWU
	 /N7WdzxwdLm1TGcGMLHpptzEsI0enQrXpxGoeHiUtG799yoll3Y4vOSkqo6VLkZ1y2gWY
	 vdpGYStYKwjmdj6Cqp98aJPk70z8KBcAfX75aZlvt1Tfxj/CfOeWW6JiYmE4fC/osMuVq
	 /9+di7+Ma0dPMYddf5cdpLipZrk1j2fn8LIxlM7LM7PMmKhX7yVdmbhmKBGexEE9NcHGv
	 Kx1Vex7vb49IZk7BJ5482PKVegs/vC6lmPN8IYpvUu4AoUoD6WUNVfliRRHdxW0Sf0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ite.com.tw;
	spf=pass smtp.mailfrom=ite.com.tw;
	dkim=pass header.d=ite.com.tw header.i=@ite.com.tw header.a=rsa-sha256 header.s=dkim header.b="fxlJEB9/";
	arc=none smtp.remote-ip=219.87.157.213
Received: from ironport.ite.com.tw (unknown [219.87.157.213])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27F25606A33B;
	Fri,  4 Dec 2026 06:45:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27F25606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ite.com.tw
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ite.com.tw
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ite.com.tw header.i=@ite.com.tw header.a=rsa-sha256 header.s=dkim header.b=fxlJEB9/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=ite.com.tw; s=dkim;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=Nn0a/JbpSWoW1ChHgV+trqgneL23Xr7UBwh9czpyl8A=;
  b=fxlJEB9/jQ8Srki0cw1c5l8WwwHChPAXO9pASMspucEd+hCAw7u0KcKg
   XqNFUfDj28zZKc1R9NnPhcT3i+0JiUcxd0owhInbYLDUCsl9iw7Mqrvho
   1H/qY/xUzvBI9uexVxq0Q8lqbKvOg4DhhjzmGeuQckEhbZKjVgg7glACO
   7UGijxeNPgTh5QsqV6Y0gJRxa1WsfDBOL6bY13oH9l9IkEjxgJ7MTt5F6
   VvSIempR8rucijZ+ROqSJY3DSJZYoiIbt/6ZHWS99SmBZcTXXmwZlwysv
   BF7Bbav3YetGLrf/oiEKyS9bryALSSk088S4qAzsSq8LqEgnIZFd1JMIw
   w==;
X-CSE-ConnectionGUID: NA17iDVtS4+H53Q+FaVNMQ==
X-CSE-MsgGUID: pa1EjnJCQCuXsamkzVHuVQ==
Received: from unknown (HELO mse.ite.com.tw) ([192.168.35.30])
  by ironport.ite.com.tw with ESMTP; 04 Dec 2026 14:45:50 +0800
Received: from jiraproxy.ite.com.tw (jira.internal.ite.com.tw [192.168.35.200])
	by mse.ite.com.tw with ESMTP id 6B46jiCR092251;
	Fri, 4 Dec 2026 14:45:44 +0800 (+08)
	(envelope-from ite_pd@ite.com.tw)
Received: from [127.0.1.1] (ITE01791W10.internal.ite.com.tw [192.168.37.107])
	by jiraproxy.ite.com.tw (Postfix) with ESMTP id 33F5A2F05;
	Fri,  4 Dec 2026 14:45:44 +0800 (CST)
From: Amber Kao <ite_pd@ite.com.tw>
Date: Fri, 04 Dec 2026 14:46:26 +0800
Subject: [PATCH v4 2/4] usb: typec: ucsi: itepd: Update descriptions for
 IT885x and IT527x series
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
Message-Id: <20261204-ucsi-itepd-it527x-v4-2-0aa4ee23c790@ite.com.tw>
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
X-MAIL:mse.ite.com.tw 6B46jiCR092251

The IT527x series and the IT8855, IT8856 and IT8857 run the same UCSI
firmware codebase as the IT8851 and are handled by this driver through
the "ite,it8851" fallback compatible. Update the Kconfig prompt, help
text and module description to cover the IT885x and IT527x series.

Signed-off-by: Amber Kao <ite_pd@ite.com.tw>
Acked-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
---
 drivers/usb/typec/ucsi/Kconfig      | 8 ++++----
 drivers/usb/typec/ucsi/ucsi_itepd.c | 2 +-
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/usb/typec/ucsi/Kconfig b/drivers/usb/typec/ucsi/Kconfig
index 7c42f59a07ca..e116d2b137e1 100644
--- a/drivers/usb/typec/ucsi/Kconfig
+++ b/drivers/usb/typec/ucsi/Kconfig
@@ -105,15 +105,15 @@ config UCSI_HUAWEI_GAOKUN
 	  called ucsi_huawei_gaokun.
 
 config UCSI_ITEPD
-	tristate "UCSI Interface Driver for ITE IT8851/IT8853"
+	tristate "UCSI Interface Driver for ITE IT885x and IT527x series"
 	depends on I2C
 	depends on DRM || !DRM
 	select DRM_AUX_HPD_BRIDGE if DRM_BRIDGE && OF
 	help
 	  This driver enables UCSI support on platforms that expose an
-	  ITE IT8851/IT8853 Type-C Power Delivery controller over an I2C
-	  interface.  It also supports DisplayPort alternate mode, including
-	  HPD notification through the DRM bridge.
+	  ITE IT885x or IT527x series Type-C Power Delivery controller
+	  over an I2C interface.  It also supports DisplayPort alternate
+	  mode, including HPD notification through the DRM bridge.
 
 	  To compile the driver as a module, choose M here: the module
 	  will be called ucsi_itepd.
diff --git a/drivers/usb/typec/ucsi/ucsi_itepd.c b/drivers/usb/typec/ucsi/ucsi_itepd.c
index 9778d1fb156d..d3938e7c3cbd 100644
--- a/drivers/usb/typec/ucsi/ucsi_itepd.c
+++ b/drivers/usb/typec/ucsi/ucsi_itepd.c
@@ -763,5 +763,5 @@ static struct i2c_driver itepd_driver = {
 module_i2c_driver(itepd_driver);
 
 MODULE_AUTHOR("Jeson Yang <jeson.yang@ite.com.tw>");
-MODULE_DESCRIPTION("UCSI driver for ITE IT8851 and IT8853 Type-C PD controllers");
+MODULE_DESCRIPTION("UCSI driver for ITE IT885x/IT527x Type-C PD controllers");
 MODULE_LICENSE("GPL");

-- 
2.53.0

