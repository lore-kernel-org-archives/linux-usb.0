Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907335;
	b=31fwCShVlLuJdeDAqMgvrfB1ij33qTYXubE9Mo9qx7pWYYynw5UJB4WATdr9O3GziTef
	 TCYMx47718rUYTMiuxE9BwSuJvCAd/aXWoYrwDf2pFNLprerR4t35vl8N+eGhULqtwpZX
	 PQ91urXumzZkCA/XgXbuff6fE9kx31I6QhRTR9a33PoCUgrGhvo5HnvXIBnOSCVSLwZD+
	 ouLULvE+HH1DJ53HKwhTaFyluy6qkzpdM1rEOCM8LXHsAyqBAtCo9gCBJzy5iRPeCEYYS
	 WPGiO1HcsdaZPPbfqGKpgoOSmiw+Gn28BzoI3+X4QnbF1q6Wrhlgl66Bzlyf0o7m66g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907335;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8gQQ2gghzOlxrDUv0b4wopeQy4vBrvP17GC1g+sy0Y8=;
	b=r2iw4vyAu51mmOdYRWV9nzg5TuaA/PZy57R6nLA1r0O0IJsjNkQN+ihes49bSUwsFG/q
	 ERlcPIA4q1a+WSOeEMGrg9cB5Uyk8CUrNeK7rkXHNBkLEngkRjsIhybt+fnvGLPO2WdOR
	 akI13HgLxgbxVtAyGEIVYP2ectGiYmoJkGtF/vV0tVhyuO8VMte9BtvF+abloioaX1mH2
	 1T7wMK6JQGk24JwJkJ20sD+n4IPjbuDPWZF4MOFzWaReiZLsY07rUnUwnYdwvneQ5h+A5
	 NbfsxSxhbPrhR4WodODEn3JLNFvAuAdI+ifAblqxSLfw6+i6d3WeaIVf8q6mEGpW1Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OAxsELTN;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 290C2606A32D
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 12:55:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 290C2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OAxsELTN
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so15989385e9.2
        for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 04:55:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796907333; x=1797512133; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8gQQ2gghzOlxrDUv0b4wopeQy4vBrvP17GC1g+sy0Y8=;
        b=OAxsELTNWZ9j4037CMcNsUwFZWMo3v7yDuXFMLcVwiJpTOUTOf7gwY0zQDwXcBYojv
         ggaNYJ0OQ8gSd6mHofDQ86NYeHOo78lHI+Y25ZUnbwl6aY1v6hIgoYpIefKnt7NsINwt
         0fGVvBYmULiCByqKNIpzf5nYi0WVsk50H0P1JiqvuACsigPk27E4oA0QmGezbVB6tFWo
         eWRMoA/WnEG4IfOW+hfRc7x6rzisVIcHfzrr0Cy7McOyS1i899+Eh5QM0fer8Y8Ev6wm
         Hp2ExhRo6aFzwm7xd7n0w2EW6vdlgfUx2ASYAPZxT28AZVr8NIicDWkd0cPklKAWzEpG
         toqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796907333; x=1797512133;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8gQQ2gghzOlxrDUv0b4wopeQy4vBrvP17GC1g+sy0Y8=;
        b=qe7U/BtkRF2RDxqEhdb0pKW20JEMLjaceamGvLjgspXnYZLc1rXVmk4Y71hovlg59u
         jFuG+T+/0Cl9AI8DocDmFiJfWMur3/+pzQrzXthT8ofD0Rq0W9dOKBOKi1HPOztsQJiq
         Q+bhb/SpmZcO7YE/4rUl5jXBvWfvJexoOwFwLpquqW0t7ySA2wpS+hIbO4YFuS8ALKlG
         vF9nlwRmCmarzjhAzibLzJGhWwMbmCmgcAuFkH/K/8u3/thJNp2qDDoE69TCzP6IHZde
         pyKT9w9EFsOyt/A8pRp43xzvAFdY7Q9aiWWFtS8X0Ud0qkwHktbTcA+IHYwjpT2mDP4M
         ZrzQ==
X-Forwarded-Encrypted: i=1; AL+hErGoOqgTAP4uBs4CRcJZhnaQvb/mTc1GUxX6EMyVhkJKqBD2AIQTTy1mlrnFAovG1XsyU9ihMCP+8to=@vger.kernel.org
X-Gm-Message-State: APuU4Z9O8jezecv0K4SERSg5g6oHe+430fBzhTzELceWqdB+gd2qrTqg
	vRLDMSlVsxd7+LOPtdekMPhVYSq4JAD9ryHbhWzrgzMXTFL/jHJOeW+H
X-Gm-Gg: AZFdTZfcYYyHM3SWWtp7kBKZdeAW5yhAOat3p4o7tq6zFk+EDVC18go8xXYkir5E0Sh
	YlbxFJnMA2ylczZi3K+oGqBKe/D0rOtBvBJDHrgQ0PrK8M1jEVUQLUvOJ/YiyVdfMOvPCROb0S1
	tRSF8IhS6Y/yIkFcfCDo0qfHgeyZPRjz5xqvBZLQx9HQ4g74pcET/9w6l/sDTBYfnAf1CPoOq9w
	0wvz+Ta4+aPq4dpd+U/ZDqLqhvh4ltAXCnVPuwjumUUcVE354Op0mwYoNN1atN+/rvCDm1Yr3HJ
	M+dqYNKVn4jcQg0kqw3jNxQHUhTbMhZarasmQ3dCRaaV94tlRlA8bdjCbj2QtBLhKYSDTYh0waC
	mZ6fmM4Tsg/U+UdP0ypw/NomOKv0lnnQ8q+ZxC3g6MJuldKHpG8UwV9pI5HwA7o3CJsw7X2jROi
	HdZVYOQRlCdukjUJ3T+t9lYxBpVQ6Aow8aT/ELmMS9d7NahWodw4yqH8kWJVj58If4IU5XOFjmV
	iNcAWYd7RppWW1ZAfKyZLAHsd7x4YKc+4j83MRUWff7m/WhaLWi5xnPlaHLStrH5+PX5TVRyab1
	pDefbqQibmTugKB5FE1img7oIy7OD2c=
X-Received: by 2002:a05:600c:354c:b0:4a6:30c3:1114 with SMTP id 5b1f17b1804b1-4bc0ed1dec9mr121984315e9.12.1796907333400;
        Thu, 10 Dec 2026 04:55:33 -0800 (PST)
Received: from rpi5.lan ([37.228.200.172])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1aaf2cbasm43384785e9.4.2026.12.10.04.55.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:55:32 -0800 (PST)
From: Fabio Baltieri <fabio.baltieri@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org
Cc: Griffin Kroah-Hartman <griffin@kroah.com>,
	Mario Limonciello <superm1@kernel.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Frank Li <Frank.Li@nxp.com>,
	Pengfei Lv <lvpengfei20@huawei.com>,
	Shunbo Shi <shishunbo@cmss.chinamobile.com>,
	Lovekesh Solanki <lovekeshsolanki00@gmail.com>,
	Nikhil Solanke <nikhilsolanke5@gmail.com>,
	Fabio Baltieri <fabio.baltieri@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] usb: hub: disable autosuspend for Cypress CY7C65642
Date: Thu, 10 Dec 2026 12:55:30 +0000
Message-ID: <20261210125530.3376-1-fabio.baltieri@gmail.com>
X-Mailer: git-send-email 2.47.3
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

Add the Cypress CY7C65642 (04b4:6572) hub to hub_id_table with
HUB_QUIRK_DISABLE_AUTOSUSPEND, matching its sibling CY7C65632
(04b4:6570). Without this quirk, the hub can enter runtime autosuspend
before downstream devices finish powering up and enumerating, causing
them not to be detected.

Signed-off-by: Fabio Baltieri <fabio.baltieri@gmail.com>
---

Hi,

bumped into this issue on a custom board, no eeprom default device
config, looking at the commit history it seems like the same issue as
the previous gen device. No idea if there are off the shelf hubs using
this but I'd imagine they may be affected as well.

Cheers,
Fabio

 drivers/usb/core/hub.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/usb/core/hub.c b/drivers/usb/core/hub.c
index ade7cf039af8..a435912c2c60 100644
--- a/drivers/usb/core/hub.c
+++ b/drivers/usb/core/hub.c
@@ -48,6 +48,7 @@
 #define USB_PRODUCT_USB5534B			0x5534
 #define USB_VENDOR_CYPRESS			0x04b4
 #define USB_PRODUCT_CY7C65632			0x6570
+#define USB_PRODUCT_CY7C65642			0x6572
 #define USB_VENDOR_TEXAS_INSTRUMENTS		0x0451
 #define USB_PRODUCT_TUSB8041_USB3		0x8140
 #define USB_PRODUCT_TUSB8041_USB2		0x8142
@@ -6039,6 +6040,11 @@ static const struct usb_device_id hub_id_table[] = {
       .idVendor = USB_VENDOR_CYPRESS,
       .idProduct = USB_PRODUCT_CY7C65632,
       .driver_info = HUB_QUIRK_DISABLE_AUTOSUSPEND},
+    { .match_flags = USB_DEVICE_ID_MATCH_VENDOR
+                   | USB_DEVICE_ID_MATCH_PRODUCT,
+      .idVendor = USB_VENDOR_CYPRESS,
+      .idProduct = USB_PRODUCT_CY7C65642,
+      .driver_info = HUB_QUIRK_DISABLE_AUTOSUSPEND},
     { .match_flags = USB_DEVICE_ID_MATCH_VENDOR
 			| USB_DEVICE_ID_MATCH_INT_CLASS,
       .idVendor = USB_VENDOR_GENESYS_LOGIC,
-- 
2.47.3

