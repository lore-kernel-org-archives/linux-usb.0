Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.97.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796538765;
	b=ffuvpZlBirOD3ccPvSGVev5rCDBv+F9Yu2w+7dD/pcWWEBi8wJdh0Mjc2TYf6Pxy0dq+
	 ps47ouYrMgSV680bw3UjpS+vTkMeHuj1vHtjPMN6jx2PvRLEHRJYspt/B5/NkGdUtH2lQ
	 v/D9zYDVtPq5u93e3ZXwrDYaqTAWFDYbMi3nAqSPsebvY/QOnuzvCDOCCmAHiZjVyWjt7
	 Fwr3/w84Ias/j1Jmu3DGy3gK0KY717QNr5HJbLpJ/g6C7OfoD3z2oTaWoRRIL/LqbMiSm
	 rbczSqPlc30EaVl7Xpmh3Rs9UXxoWapSPSHqEUzYT7b5r5FtGrSoxZnQnlIgBm27u6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796538765;
	h=DMARC-Filter:DKIM-Signature:Received:X-Spam-Checker-Version:
	 X-Spam-Level:X-Spam-Status:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=sRLhbG035XV23I5uNoiA0SfpdfAqWA6cr3/qLbyOQbI=;
	b=qcurdyb7fgC8l8Vf7hVUn5hDgU7JXyjqJkQo0yjjRACIW2dX5odbsOpkVXpwZnvYNDLY
	 w4UUA7YFBzV8NglJYw1rYlQBGiRDYoPsuTnODtfaqBF64PBPgxb2VVulKkrCu2XypeCZj
	 h5911MlAPH4CJLvL3f/q09gI5Wa6t0hBqFPDbR38bmTvmNW6BnhyucyuZqYlCCYWQqe8/
	 CemTeIP7Md12oBAbjeTTQELgwWNY01RN1TrkAw03iI7/pUtz/lgHvpeZdx6+1N//9b+h1
	 s8mgDUISZqIccCQBpDtwQB1cz+4fNjS4gW0zf0SnqUqAVPu+Mg+wXj7KunXGW4CX0bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=birger-koblitz.de;
	spf=pass smtp.mailfrom=birger-koblitz.de;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=Uom7LfkK;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b="2XwT/0BK";
	arc=none smtp.remote-ip=23.88.97.239
Received: from bkemail.birger-koblitz.de (bkemail.birger-koblitz.de [23.88.97.239])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD4C7606A31F;
	Sun,  6 Dec 2026 06:32:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD4C7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=Uom7LfkK;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=2XwT/0BK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1796538762;
	bh=vJPzUm54XPRlRLIPfYMta+FvJ1z4fzVOgLuLaokfAJs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=Uom7LfkKLLvNDk2D4vHBVTgxPhIvJIvrPHkunN2/yKPg1yXoixdbXSJIYgL6oXZGM
	 Rg/vPU0JqCT45SXJ3irN415Fks1ujNFQFdXQn2tzDxhPxkTXrxZ6tWrzy6pBaU2ju/
	 XcO92UilnAG9bbtREJpVCUarY0guUNVQnKqqBXeMcv0yEqaKVt0swn0IPma1LszIvq
	 bBlF47mpTJYHmt+LlGjAbzsx/nAPQ2d2OpIKT+x9BhTzfqGhbWgCb/VvrotUc3jFnJ
	 YlwgcFp3EjL/ZbVzn+pvlG5150ELfSgiebv8RVvyvLd6YJc4NJ4GH3qj1NPmLJlDRP
	 HdvfxBQ4UpccA==
Received: by bkemail.birger-koblitz.de (Postfix, from userid 109)
	id 907E14A2CD; Sun,  6 Dec 2026 06:32:42 +0000 (UTC)
X-Spam-Level: 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1796538761;
	bh=vJPzUm54XPRlRLIPfYMta+FvJ1z4fzVOgLuLaokfAJs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=2XwT/0BKwt77J+EZlqELFccB68NqeP5l7+CwBkNR9PLT5LyI+haWOlshIqJ1bH2Ox
	 qXhThZJc93EdgnnS6qGPoQNLsp3tzj8dvpDTAJF0EtISg9iSH20jFD1DepppPNRtTS
	 OiHTPTDdCeynDz85tTf83mq+uGa8scHhrXYBDsFoEWOvsDx7b8cKcc8F1zZlo3XKta
	 1WPPjGLBsReRhKb6KZJm1Is6dIv+rz5W+rhibozPPUaRVuKWlq0RUOKv1tOSn40/Uh
	 zyEp2BZ2m9k06pwqQR9cCA3IXdThUp32YOJJFhMv3VkgWefkQXVIWBlhEW0JfS6MPl
	 uGXOUZ5PH9LzQ==
Received: from AMDDesktop.lan (unknown [IPv6:2a00:6020:47a3:e800:271c:c6c5:9fde:77cb])
	by bkemail.birger-koblitz.de (Postfix) with ESMTPSA id 0C5754A2BE;
	Sun,  6 Dec 2026 06:32:41 +0000 (UTC)
From: Birger Koblitz <mail@birger-koblitz.de>
Date: Sun, 06 Dec 2026 07:32:18 +0100
Subject: [PATCH net-next v2 1/3] net: usb: ax88179: Add PTP data structures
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
Message-Id: <20261206-ptp-v2-1-2b0785e3c0e1@birger-koblitz.de>
References: <20261206-ptp-v2-0-2b0785e3c0e1@birger-koblitz.de>
In-Reply-To: <20261206-ptp-v2-0-2b0785e3c0e1@birger-koblitz.de>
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
index 401c0bed3d28b4b94f0a0cad7509cd7087ef0639..7aab044b73ea6dbcfa73c9d061892a33088b1d72 100644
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
+#define AX179A_RX_PD_PTP		BIT_U64(56)
 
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

