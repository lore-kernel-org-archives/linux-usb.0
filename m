Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798789930;
	b=C6uu3U+VrxKc6vIiw0JzqGPVOTC+dA5flMIy2q7MYImeHm8PEvlrvCpnxmb2CTVKXPqr
	 T8JrjSjEpfBnnrripyWaJsukVsC+1YaxswQ6ROTFg2ahsWPlKQwyB6kOKmBrUlG23qsAW
	 vsdbYggGfFrFMwVA+nbgcCEL2+OyieX5dYkjk9RAxvVBw8dMokTFgtdk48C9iby3xZIm8
	 GoxAgEtBb19oguvOvEOIpGmSEll0Zsk5Juo//p5u4kunT7X0zp0S2Qee8QAk5SmOYPzp2
	 eFw0z9ib83NWbkLcGGuGVTmqi/+SR9OW3prWBrRQHb+A/zIacX1Og4iwsKZOEDPVYdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798789930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PQrZ17+45w7XJitrR8nWqP7O5lxTuE9YWsK6Np8IIdI=;
	b=rma1iod/+vd9wFggJ2gw1Td5mlEsChqA63aGbeJqmtKtIQD+yLoKYvgD9g8KBLBQn3q6
	 JsRFogmJblecgmAcTsyzMbid5yNiwYejkp5vTlP+cxv3yPLPdqSEz09Hlyd92lSSBum+v
	 ngbRgs0ikT4CIIEbVaMJthE+VHa7PqpVU9bAVN4LAXmCtsghhVZKk5ipOjABH5tijLjOA
	 HWRQJldYJDYUsidt4YmnlIYgWLJvNbR0L2TaxuVzy+YwuQ/HvF+Tvo2tyut0YuU/KEZfi
	 g+DiO53UQxuMqO1vwsE7/thI/jYVv6gqKSMd1jQS3b2NgN2tR6DgUvHQLIsOJK6EcxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XAzPNEyu;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DD47606A683
	for <linux-usb@vger.kernel.org>; Fri,  1 Jan 2027 07:52:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DD47606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XAzPNEyu
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so5736181b3a.0
        for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 23:52:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798789929; x=1799394729; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PQrZ17+45w7XJitrR8nWqP7O5lxTuE9YWsK6Np8IIdI=;
        b=XAzPNEyucG5G7NQxb7CJKcqDWewV2TnQcnwhXDpmGKWkX/SRfnsWv8H8/E5r3lQOmO
         g0Q2kK5cVTgCXyYiMhzMngU5Oz1saCZa44id/bLXiWm7iBpEPbwKpuTQ2n3urBjkmdkr
         zPKls6hsupOvm/oDXugqI3a8gsxHr0EBsRrQkk1rwE0UkgW7YovK6T0UH8o+ZUIUFyez
         gQ80H6w2mLcC5/XIU9cuES6VMb27lnoA4a4j10prhf1G+ARWv39DpDr8/QPjpR72MGZ3
         zy2IPnr55L9CwHV7tNeRF9O0GVn4wBpgwufpSW0z/S3ONpclI2eCtGnqfB9+liX30lr1
         jIBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798789929; x=1799394729;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PQrZ17+45w7XJitrR8nWqP7O5lxTuE9YWsK6Np8IIdI=;
        b=v7XIbW3yb9UO9LJQh/9hD6b/S2gN46Lr70jCqam4WqugJK7zUDxjsDacP2QCAWsQgS
         crXpIzevrrWB1rILPuVxMNPxo0qvGJZEPlKBMMziWIvOs4pAC8OjVGwaufRYmPPZd6y6
         0nq3Vq4+p7NmKFAI8Gc/F4W9umuWdyTmPkK61boachWxYStsp/30bnD1O+Eh+MX9oKwI
         deoQ2OB6EOTNwtyjhXlgl9RP2lad/ZIG5cFtwMMwy7Ita7NCfe2WFSQ3G5d8MA6Je5lh
         11h2BV/pqCr1Mz+y62dfvWeletrCj6tK0vv2lW2UP/RI/ilgeFst5kTZUpg5MFJH2Mnq
         4znQ==
X-Forwarded-Encrypted: i=1; AL+hErFfvNP+WiEBhcCX+Z79dceL71zOxoPOCQNahDG6Oxy0h1ggcLwI3wQpUxTpsPZ7LWyblvcVe6DSICQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0CO3GYGURcJUxdFbLbBa878H2PtN33ao0k3cUEIqE4xhFOb3t
	jHhOgnBsBEJwx6CLQoaGPTJu5OhrSyf/9p6tyHVQbszVRIfBoeTM7g8c
X-Gm-Gg: AZFdTZcaBJ7DjoFZgWP+UU2LIr/D2gIIMzK18dM+dylMiwu9MyfW/bXeSpEy05uZUxh
	QLZiBdquYCVVL0swz5aJ4RNoQKxVA3t4EhexSIEi26O7+6eXz2xDobaRARtN5U9EaUj6Kx5kv99
	fF1E784ZjURfjVEsR9Xua2K2SGgm2xMIzBjrJp4edQ+y1YZDtyzy5L0zvWux038g/uEJyH8LqRA
	RxyXF/4Vu1/4aR0RHOs0JaI/NZTSJAUNBpOMQoitXyofiGtoshC1Ao2eHsOgV2NfoQ2GqTjbtY4
	RGu8ZeL69gI417uk93ACWCt2Jnwm5WoG8WqnG4tCBlGoscULQAZXwoDzuyOBZ9j3/Ofe3JiBBMI
	RSbgf6xfVrGfY6K6jDemg3YPweZNcabRL2EfYzzYvVPlq2G2ORda5hs7EW9BVvofpKQy1zLxrFt
	XpvzLMQLXVRJQraPoe1JM6ttt9bwEW3Yl1Caipp4O1BmyGVM2BhuRdZaeAWhO6VCknpHbMNKAOL
	NDEuwitnYyYU8HeGJes4xd585eNfmg37D+LDCllEt+SKHLZIgKkUo05uxW0ScLhyhpIcpnzd96Y
	pFQBIhApH/NI3+W1lK/wThKEn+QIJ/XEq9tDdnBKPbSNRMtdJeHBGQsyixohk6IDdJVeNKDwoRy
	mVdGlwEz2ufHeEetZJQ==
X-Received: by 2002:a05:6a00:a244:b0:890:a995:1f56 with SMTP id d2e1a72fcca58-8f274dd3322mr25961689b3a.17.1798789928798;
        Thu, 31 Dec 2026 23:52:08 -0800 (PST)
Received: from unbroken-owlet ([104.28.242.147])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628b576sm28642517b3a.44.2026.12.31.23.52.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:52:08 -0800 (PST)
From: Rajanwita Bandyopadhyay <theunseriouspupu@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Antti Laakso <antti.laakso@linux.intel.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Rajanwita Bandyopadhyay <theunseriouspupu@gmail.com>
Subject: [PATCH] usb: misc: usbio: fix kernel-doc for struct usbio_device
Date: Fri,  1 Jan 2027 07:48:21 +0000
Message-ID: <20270101074821.1518-1-theunseriouspupu@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The kernel-doc comment for struct usbio_device duplicates the
@nr_gpio_banks and @gpios member names instead of documenting
@nr_i2c_buses and @i2cs. This causes W=1 build warnings:

  usbio.c:117 struct member 'nr_i2c_buses' not described in 'usbio_device'
  usbio.c:117 struct member 'i2cs' not described in 'usbio_device'

Fix the member names to @nr_i2c_buses and @i2cs, and correct the
descriptions from "busses"/"bank" to "buses"/"bus".

Fixes: 121a0f839dbb ("usb: misc: Add Intel USBIO bridge driver")
Signed-off-by: Rajanwita Bandyopadhyay <theunseriouspupu@gmail.com>
---
 drivers/usb/misc/usbio.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/misc/usbio.c b/drivers/usb/misc/usbio.c
index 0d08d75139de..be836c90d4e6 100644
--- a/drivers/usb/misc/usbio.c
+++ b/drivers/usb/misc/usbio.c
@@ -81,8 +81,8 @@ struct usbio_fwver {
  * @cli_list: device's client list
  * @nr_gpio_banks: Number of GPIO banks
  * @gpios: GPIO bank descriptors
- * @nr_gpio_banks: Number of I2C busses
- * @gpios: I2C bank descriptors
+ * @nr_i2c_buses: Number of I2C buses
+ * @i2cs: I2C bus descriptors
  */
 struct usbio_device {
 	struct device *dev;
-- 
2.30.2

