Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043544;
	b=i4F1isdWbcE0/uJh3R7eUOVTOS6Me8+C0lM6ssIz6taFeXv3CuhzXDeXetBPZwNPAfee
	 4KooCgpjKbh9lH3JLvHuqDjwchnm8hjAjtnNi+OPIxRZUkCfmYiSLOeUkukYoC3xLfxVt
	 xSU9+WLWQFdhpwu1VRQl2cG7EwVvqNsJ7/N2IM3dTuJJHBaT/QCN1Ml0fUHtGBi4jwFjt
	 rXNY8HfsN0Uli+9b6OQuWlOlvkIB3vEr3qn0RQFWNvNaWLyJ9vOspGb5obJXiGc0Oz2UP
	 nTXFNLLE/kvG9bF4SKbrnaUwiy7L/23P5Ly6vfQGK/PmsV4BFLvl0GnQJ34Idlxtb+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043544;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Jm09vGbfOUnrCNWCUY33YCvA2HvYjZukKG6BQiSaXAU=;
	b=hwMUZCtmet07pXIOIzaHYCU25be8wKAJYZzacIq8mk+qzhQqt4Z6MmfqDJE962vYuClW
	 eGOvviT9Hf4R36wIzODJW2wiLSf/hLtYgAu4uH3WM7dR5rHS0FZWDQREI7GHjrINddBqT
	 xEBCQNZ+H4PjXTgIQ6TnC4QTRj7QB4bqWI32r0c4YwnUXnfzMG9vXnISdt8LdNKFE+5ML
	 TZ8bVRVgi6+JxXmRgGmjTZ4VhlKAOkldk0DUY3GmALW+uw0H05uJl5gOMWv92ioeR3VxG
	 pnZX5oQebQQFW7U9v/wmi0u801ScDUURtvtRGrQkN2EcMY7eYCFcIwfQj+D2M1MpY4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YPi1hukc;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21076606A332;
	Mon, 30 Nov 2026 12:59:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21076606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YPi1hukc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Jm
	09vGbfOUnrCNWCUY33YCvA2HvYjZukKG6BQiSaXAU=; b=YPi1hukcZD2jTfNuZQ
	kUV/6L4u0amR823wI/MNLqYfNeYmLoupwhnXXaJaI58EsOrmW4EqO4taz/cK13Sp
	exF8RDseZd3OoWdHpwkfbzoq4GiC86UWRBg0k4PYnwpnB0ldUb9OxyJAou9q24OL
	RbDG+Tge9lRLBiOr3rUHJaJyQ=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD3_6kDcw1rna2VLQ--.41973S2;
	Mon, 30 Nov 2026 20:58:44 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: heikki.krogerus@linux.intel.com
Cc: gregkh@linuxfoundation.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] usb: typec: hd3ss3220: select REGMAP_I2C
Date: Mon, 30 Nov 2026 20:58:41 +0800
Message-ID: <20261130125841.77570-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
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
X-CM-TRANSID:_____wD3_6kDcw1rna2VLQ--.41973S2
X-Coremail-Antispam: 1Uf129KBjvJXoWruw4furW5Gw17Cw15Xw17trb_yoW8Jr45pF
	Z7Kay7Arn7JayayF4jyryIva45Gan2gry2yrnFqw1FgF9xuFy7u345tayrWa4DArs7ArWj
	qFWUWFyrGrWxJr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRsiSPUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7QT7xGsNcwQkngAA39

hd3ss3220.c initializes an I2C regmap using devm_regmap_init_i2c(),
but TYPEC_HD3SS3220 does not select REGMAP_I2C. The driver can
therefore be enabled without the required register-transport
implementation and fail to build.

Select REGMAP_I2C so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 1c48c759ef4b ("usb: typec: driver for TI HD3SS3220 USB Type-C DRP port controller")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/usb/typec/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/usb/typec/Kconfig b/drivers/usb/typec/Kconfig
index 2f80c27..98c7aa2 100644
--- a/drivers/usb/typec/Kconfig
+++ b/drivers/usb/typec/Kconfig
@@ -81,6 +81,7 @@ config TYPEC_HD3SS3220
 	tristate "TI HD3SS3220 Type-C DRP Port controller driver"
 	depends on I2C
 	depends on USB_ROLE_SWITCH
+	select REGMAP_I2C
 	help
 	  Say Y or M here if your system has TI HD3SS3220 Type-C DRP Port
 	  controller driver.

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

