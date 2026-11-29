Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.97.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795944606;
	b=yeL4dnLF/FV14Ql7L/igD9oRclcn6Jd8rsnegB8qcfcxoTMTuM1+KRpV8Yk6reyW34qz
	 m8sg9Ta1TT/KYYmGZah2lgEjK6ImRnqXGgGW1fspRWwzD9Su1aVlRZeEgWXs4Myl3IlP1
	 ZG/drMkSLrgVDbZrIeFyCi/YodL5HGz2MCX/qZIz14CCT93KSb4JDlBQ+qldCxm0Y6m60
	 Abm9Dfbhl2RmzJhZqhzlaOtAliJTGOQSzPBOVvJrmmyggq8v3kt9rFg7+EDYvqCqhfvpl
	 dOuRvpDtJ5LF3WnvCs1yT37W12rBzFCfwKAK+tqDAUGijznfvPPE26fxEN7GBymvrCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795944606;
	h=DMARC-Filter:DKIM-Signature:Received:X-Spam-Checker-Version:
	 X-Spam-Level:X-Spam-Status:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=PUR4ZKM0RSS4rmu449DZlKfIQpLo4Jmic+tz7iV6GmA=;
	b=jC1qqdBtRsC9YEymj2Gn5M8qT4BFP4QFxEYEsSs571YqJK5gx8tsnFVIaouU9/pa7hOg
	 Iv0WSwk2sj+phHZ+LACvJ+sxfB67H2m0zSMTeNSzR5xujVi6DxrPKLQvErNPE/Tj7htJR
	 cRQ0yLtOGNOo6trdubrnKB3f1vIAfGnx2cGvPRakY2LHwD6D4KCVBYyRnFB22MdG28RjR
	 rU0SdAxlwNUkLh/zaZSFcteiw3AXw9TQs9iXuV53ALtOjRkDqIzs331BXYscw2JqY1osu
	 6Gf7T1v0g6lczPKwPr1vM1Adkd/eifg/pEWVzJbB15MQ7N88mTQ0TkWs7s8yeYTQDWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=birger-koblitz.de;
	spf=pass smtp.mailfrom=birger-koblitz.de;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=UgbMDQUv;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=MNG0u2Kz;
	arc=none smtp.remote-ip=23.88.97.239
Received: from bkemail.birger-koblitz.de (bkemail.birger-koblitz.de [23.88.97.239])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D6BD606A327;
	Sun, 29 Nov 2026 09:30:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D6BD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=UgbMDQUv;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=MNG0u2Kz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1795944604;
	bh=Z6et8GFNm8Tf6LEatnqDb3Lahf+xZcULzE5r6Fqu5IM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=UgbMDQUvI76ZmXr5rsWb2VA6vgsGH3PTrM7gsv/m+8ulelrS+/mQeXISzM4dwPqXP
	 m3+jwow+d09+EV80+e1it00QZbOEizIePVN6P4zZZ2AK7fJbcYXhsb1gfj+6SQ3j20
	 jcEPoAOOLNn6Ne7QADTJeZAZ8Xk5ADWU8xtD7DsftQ1Zuo/yFfDGiCk3XV/G7bUqbZ
	 Vb0793tonUCgjmqY/hutcUJhHg82Gz/ohcDvleTeyZ0Rn5Wh381e4cVDvtxvE4MT3W
	 8IIZPSymwWtKa2+iZ6YsTQhvA6SBGjnGvEpnJY+tV4zAFRMIzONhLpygMFYXkBmgyN
	 CrgZ7Qo6FYpCw==
Received: by bkemail.birger-koblitz.de (Postfix, from userid 109)
	id A31CE49B60; Sun, 29 Nov 2026 09:30:04 +0000 (UTC)
X-Spam-Level: 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1795944603;
	bh=Z6et8GFNm8Tf6LEatnqDb3Lahf+xZcULzE5r6Fqu5IM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=MNG0u2KzhDlxz6Srm7xEzNjtVAMKunfrYC+kFmwaIWhdHHd9CcqFTSo7K4b1va5GD
	 pq7l6sUZeSIkI8A5AJ7vvBcJodwSl7GT8rUxu5Fyy0F+Ee2/Wmy5FGxtg04xnZ/3JG
	 luEHRqF4npLTT7X6viB1NiUMcHe9X1xOTipN6/enU8fzqJqbOjU4qq4Wv3nY8tXNyJ
	 I8TDTiozwInP1gNXJdo0CDhn2EMzqQxJfd/OsmzfVnxqMhGG1+UBSXpAZYWf13Wu8x
	 /Em+vTTF6bcyWWkw6HHzJjTqkJEf2xK0AfH64Y1joIwuMEeHNYXxBsksi6Z77yEnRA
	 x0m0iYq6+LUjA==
Received: from AMDDesktop.lan (unknown [IPv6:2a00:6020:47a3:e800:271c:c6c5:9fde:77cb])
	by bkemail.birger-koblitz.de (Postfix) with ESMTPSA id 3712049B54;
	Sun, 29 Nov 2026 09:30:03 +0000 (UTC)
From: Birger Koblitz <mail@birger-koblitz.de>
Date: Sun, 29 Nov 2026 10:29:50 +0100
Subject: [PATCH net-next 1/3] net: usb: ax88179: Add PTP data structures
 and definitions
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
Message-Id: <20261129-ptp-v1-1-8148c402beaf@birger-koblitz.de>
References: <20261129-ptp-v1-0-8148c402beaf@birger-koblitz.de>
In-Reply-To: <20261129-ptp-v1-0-8148c402beaf@birger-koblitz.de>
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Richard Cochran <richardcochran@gmail.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org, linux-usb@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Birger Koblitz <mail@birger-koblitz.de>
X-Mailer: b4 0.14.2

Add a PTP data structure to ax88179_data. Define the registers for
enabling PTP and verifying support for PTP on the chip.

The registers relevant for PTP on the chips have a width
of 32bits. They are transferred over USB as Litte Endian.
Add ax88179_write_u32() for the register writes.

Signed-off-by: Birger Koblitz <mail@birger-koblitz.de>
---
 drivers/net/usb/ax88179_lib.c | 20 +++++++++++++++++---
 drivers/net/usb/ax88179_lib.h | 10 +++++++++-
 2 files changed, 26 insertions(+), 4 deletions(-)

diff --git a/drivers/net/usb/ax88179_lib.c b/drivers/net/usb/ax88179_lib.c
index 821ee9cd8ded1b8f1e425bcef493fb175ed30376..5f2b76010e30c3bfad8ac767b683701bc59c8d07 100644
--- a/drivers/net/usb/ax88179_lib.c
+++ b/drivers/net/usb/ax88179_lib.c
@@ -70,14 +70,20 @@ static int __ax88179_write_cmd(struct usbnet *dev, u8 cmd, u16 value,
 void ax88179_write_cmd_async(struct usbnet *dev, u8 cmd, u16 value,
 			     u16 index, u16 size, void *data)
 {
-	u16 buf;
-
 	if (size == 2) {
-		buf = *((u16 *)data);
+		u16 buf = *((u16 *)data);
+
 		cpu_to_le16s(&buf);
 		usbnet_write_cmd_async(dev, cmd, USB_DIR_OUT | USB_TYPE_VENDOR |
 				       USB_RECIP_DEVICE, value, index, &buf,
 				       size);
+	} else if (size == 4) {
+		u32 buf = *((u32 *)data);
+
+		cpu_to_le32s(&buf);
+		usbnet_write_cmd_async(dev, cmd, USB_DIR_OUT | USB_TYPE_VENDOR |
+				       USB_RECIP_DEVICE, value, index, &buf,
+				       size);
 	} else {
 		usbnet_write_cmd_async(dev, cmd, USB_DIR_OUT | USB_TYPE_VENDOR |
 				       USB_RECIP_DEVICE, value, index, data,
@@ -129,6 +135,14 @@ int ax88179_write_cmd(struct usbnet *dev, u8 cmd, u16 value, u16 index,
 	return ret;
 }
 
+int ax88179_write_u32(struct usbnet *dev, u8 cmd, u16 value, u16 index, u32 data)
+{
+	u32 buf = data;
+
+	cpu_to_le32s(&buf);
+	return __ax88179_write_cmd(dev, cmd, value, index, 4, &buf);
+}
+
 int ax88179_write_u16(struct usbnet *dev, u8 cmd, u16 value, u16 index, u16 data)
 {
 	u16 buf = data;
diff --git a/drivers/net/usb/ax88179_lib.h b/drivers/net/usb/ax88179_lib.h
index 401c0bed3d28b4b94f0a0cad7509cd7087ef0639..0a73111c0211baa4dbcaff9c14b83fe15c6afd8e 100644
--- a/drivers/net/usb/ax88179_lib.h
+++ b/drivers/net/usb/ax88179_lib.h
@@ -43,6 +43,7 @@
 #define AX_PAUSE_WATERLVL_HIGH			0x55
 
 #define AX_FW_MODE_179A				0x01
+#define AX_USB_EP4_EN			0x02
 #define PHYSICAL_LINK_STATUS			0x02
 	#define	AX_USB_SS		0x04
 	#define	AX_USB_HS		0x02
@@ -121,8 +122,8 @@
 
 #define AX88179A_VLAN_ID_DATA0			0x2C
 #define AX88179A_VLAN_ID_DATA1			0x2D
+#define AX_RX_BULKIN_QCTRL			0x2E
 
-#define AX_RX_BULKIN_QCTRL			0x2e
 #define AX_GPHY_EEE_CTRL			0x01
 
 #define AX_CLK_SELECT				0x33
@@ -241,6 +242,7 @@
 	#define GMII_PHY_PGSEL_PAGE3	0x0003
 	#define GMII_PHY_PGSEL_PAGE5	0x0005
 
+#define AX88179A_HW_EC_VERSION		0xFB
 #define AX88179A_SW_REVISION		0xFC
 #define AX88179A_SW_VERSION		0xFD
 
@@ -261,11 +263,13 @@
 #define AX179A_RX_PD_L3_IP		0x20
 #define AX179A_RX_PD_L3_IP6		0x40
 
+#define AX179A_RX_PD_HDR_CRC_ERR	BIT(7)
 #define AX179A_RX_PD_VLAN		BIT(10)
 #define AX179A_RX_PD_RX_OK		BIT(11)
 #define AX179A_RX_PD_DROP		BIT(31)
 #define AX179A_RX_PD_LEN		GENMASK(30, 16)
 #define AX179A_RX_PD_VLAN_SHIFT		0x20
+#define AX179A_RX_PD_PTP		BIT(56)
 
 /* RX Descriptor header */
 #define AX179A_RX_DH_PKT_CNT_MASK	0x1FFF
@@ -290,6 +294,8 @@ enum ax_chip_version {
 	AX_VERSION_AX88279		= 0x7,
 };
 
+struct ax88179a_ptp;
+
 struct ax88179_data {
 	struct mutex medium_status_mutex;  /* protect AX_MEDIUM_STATUS_MODE */
 	u8  eee_enabled;
@@ -317,6 +323,7 @@ struct ax88179_data {
 	struct phylink_config phylink_config;
 	int (*resume)(struct usb_interface *intf);
 	int (*suspend)(struct usb_interface *intf, pm_message_t message);
+	struct ax88179a_ptp *ptp;
 };
 
 struct ax88179_int_data {
@@ -335,6 +342,7 @@ int ax88179_write_cmd(struct usbnet *dev, u8 cmd, u16 value, u16 index, u16 size
 		      const void *data);
 void ax88179_write_cmd_async(struct usbnet *dev, u8 cmd, u16 value, u16 index,
 			     u16 size, void *data);
+int ax88179_write_u32(struct usbnet *dev, u8 cmd, u16 value, u16 index, u32 data);
 int ax88179_write_u16(struct usbnet *dev, u8 cmd, u16 value, u16 index, u16 data);
 int ax88179_write_u8(struct usbnet *dev, u8 cmd, u16 value, u16 index, u8 data);
 int ax88179_mdio_read(struct net_device *netdev, int phy_id, int loc);

-- 
2.47.3

