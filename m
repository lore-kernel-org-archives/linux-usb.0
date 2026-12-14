Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.97.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268292;
	b=0/+F2ApE9cPRJsmA99z0cFEFBelPqGRwR7N1epG8SxSynO+XpmCAuQpphLQNyfWKc6/K
	 UIV+zAzaLKPhw11b5fYoyVtf/Zv6+89jwlbQC4jsYru4ix+WBzPtxrzE9l71FKCSHKaHn
	 IwDreB8FtV0QNPF/EUUgJTkGsqiKnfEw6VwgTf0DKEhwNini497XrqBdbSoeKjXRtbeQV
	 yXkz5jZ8kGYsKGMdBU6jk0MKZheekS0NI5D7R08zD6YOW3OJvHmn6NdLv38UvMde16/dR
	 pCYNKL3TPaGv31SDx0UBgUCr19Im5u0b3mH/Qx3NEsKmj3lLW7c6wEGcgZptALj6NQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268292;
	h=DMARC-Filter:DKIM-Signature:Received:X-Spam-Checker-Version:
	 X-Spam-Level:X-Spam-Status:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=sRLhbG035XV23I5uNoiA0SfpdfAqWA6cr3/qLbyOQbI=;
	b=EfZElVtcaIylUIRWZvOyrSBnT4LP70rOzY8bII+8JbAPVmC1PghikAdsS70wVqEcHKu5
	 70l66IkKCuyTJGqokHJi+nIF1OJY4fCkqw25/GLQmh3m1bBzt75Hp+agHmZ3z+K33LxJi
	 H5RsM2yxuiuk2Mh1ZnX9dGzK6a0o86rB+GJrY+rh9Pt9cpCVZyQKjIfpIqdCQJuI4u4xI
	 3i+0azqyEm77zjkx/yv62R2xdCi3ZmwnC53iBLMbc0cf5RinQJdAxPqct+oYh5uCGobsi
	 eVBHLTRIETES8UpIe+mchjLJSAPclTRbBqLcoxgPtV1RCeGn0+8sevzwel54gy5NeNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=birger-koblitz.de;
	spf=pass smtp.mailfrom=birger-koblitz.de;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=uAoskFhe;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=MXJp3VUA;
	arc=none smtp.remote-ip=23.88.97.239
Received: from bkemail.birger-koblitz.de (bkemail.birger-koblitz.de [23.88.97.239])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7A06606A327;
	Mon, 14 Dec 2026 17:11:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7A06606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=uAoskFhe;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=MXJp3VUA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1797268290;
	bh=vJPzUm54XPRlRLIPfYMta+FvJ1z4fzVOgLuLaokfAJs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=uAoskFheu0+z8ytfcf7Yxe/S+8eC0stCuoWZUkLygmq9YPs/lw/l9tuNEEFEn702m
	 vly2VijfIQDhg2zYIsDPc+3fBe6Oj+RTbqvWkbIjV5x57redkXCmgruxr35/yGP0ry
	 9n6fxhg2NpIDNIfRafkdqtt+0EnH5Dohc/7iYdbbqC9IcWBOz02xZw6zACvzbzUKB4
	 G8u5pSMXYwUVdM0b/awI2l7yuEjY2wqsZqk0TqCFBgqsMhI7xQoF0QoKML2WtKiDaj
	 0FiGBjAcKUYAClnt2z7jUBL6WBsCJ82hjktMs6avPgojKN9J7rwuTG6haDDTzxfRvU
	 U9wG40fIxDk2Q==
Received: by bkemail.birger-koblitz.de (Postfix, from userid 109)
	id 4AEED4A18A; Mon, 14 Dec 2026 17:11:30 +0000 (UTC)
X-Spam-Level: 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1797268288;
	bh=vJPzUm54XPRlRLIPfYMta+FvJ1z4fzVOgLuLaokfAJs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=MXJp3VUAfSpSLl9H2Is0wHREfxquf7UzpkGyBaqsu9GyTn1mRmB24GwqmKUPz0Bhz
	 KMO1hcJQFENEc0n0Pi09jP88TEIeu5pKGIHHrAxrCeCHhtclgqBUqoR/2e0tqUPgBa
	 NXXXZEjnw4e2NZZC3JciYq8wawnJmyfPJ1W9A8Sv22p3pfX9nimCVsavYBCI+dLmhD
	 Yqe7yZzZWHJ1dMVmtV/TTuIixvLmKTKMFhdUiXmG0jQTZ2EgVOymz4H/cuPv2NRQlN
	 U3Gkoz67T9j41VUYgy6Fjkni4Ngvp6nRI7gY+dwvuudtaLlIIRWwyQ7wUGqrvfntyW
	 4c/VqGIhijkJw==
Received: from AMDDesktop.lan (unknown [IPv6:2a00:6020:47a3:e800:271c:c6c5:9fde:77cb])
	by bkemail.birger-koblitz.de (Postfix) with ESMTPSA id 50C5B4A17A;
	Mon, 14 Dec 2026 17:11:28 +0000 (UTC)
From: Birger Koblitz <mail@birger-koblitz.de>
Date: Mon, 14 Dec 2026 18:08:48 +0100
Subject: [PATCH net-next v3 1/3] net: usb: ax88179: Add PTP data structures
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
Message-Id: <20261214-ptp-v3-1-6c4e3f343c31@birger-koblitz.de>
References: <20261214-ptp-v3-0-6c4e3f343c31@birger-koblitz.de>
In-Reply-To: <20261214-ptp-v3-0-6c4e3f343c31@birger-koblitz.de>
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

