Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.97.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511943;
	b=qA7bkA0MvMDVLFDjmVFxCDNoIWSlqtI/36Ex7qKoqyGd7qpZQ+j+7O8rDGb1qMe0dgRW
	 +01P1cMWORqMdcxTw9zc9lb9DSe5aw+eF6aY1oSXLgwTe7h7jHywIr0jPwIGqFRjLH7dU
	 CxLoyepg+c1YU0UPOlCujR0cj568y2EO1DhQWj2ctnbqkfMvYRledZiNTh1lHXjqgfle8
	 1w836T3+cjuHg4e9iCwJJitO7yRsqJoDyCWeZcUQz4iE38+VaxctHic3bhyrhYq0u3jyf
	 nT22B317Z6wLxXULwftN8WDi2U0DSiwk4UyuPo+x7zQq+WoQkm6aT0AQgfoYRvM+JAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511943;
	h=DMARC-Filter:DKIM-Signature:Received:X-Spam-Checker-Version:
	 X-Spam-Level:X-Spam-Status:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=S0HBd5FzjK14UDzK7ikA8Anl1GNFviuq6adDKXifdKU=;
	b=ZmBn6pmgUvGZmff8EzINIKmizw9ztB0dI0VYkIYQccY2NYLFty4U5PNI8SIO9x2wQ78h
	 UlV1QerCf5/skGQfkzYKkIahgLEbmbn5ZTmaAzvhOXpzbCBBP2FpYRhy38GzXDj6f1kKe
	 ZaKmyEGX0hZ/Dk6hlfZ8Qkx9nFCI3DPgCpQazeOOdtRld8s3OVjYAEGzcIviv0cvlerLv
	 km7ba5Y+9S8IIBIFa9/lyEyLARcV95hGf+SeuCgtko1VXcftQv8b6cU/nWO5AH2ejXWJ8
	 U3dMbqZGURqwDLhyDab1PVzTiWjJKBmZ1F0y/NuwRpGFuw0tQE+W+yoFQ06g8qZtMwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=birger-koblitz.de;
	spf=pass smtp.mailfrom=birger-koblitz.de;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b="I3F/hsUB";
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b="miIAcW/V";
	arc=none smtp.remote-ip=23.88.97.239
Received: from bkemail.birger-koblitz.de (bkemail.birger-koblitz.de [23.88.97.239])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A30A606A329;
	Thu, 17 Dec 2026 12:52:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A30A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=I3F/hsUB;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=miIAcW/V
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1797511935;
	bh=aed3nNtcfSoBOa1RfIgvvLC72xczuvAoBkOpu0s0dNc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=I3F/hsUBKtymvwTlU1d+ql6dPruKUHv0LssawKAIC8PxdN+hnCif5L6cYY5ik1iOv
	 8ZsCuRxzJG0jQAYoGNtoFsBVg0wbmsS5zVJgIJIfZKLxRsuH8kq/T1CvfECch1234B
	 zk+WIydM4MnBeGCkUu7da9z8qtpXfOZ/bdTkfCAB4gjFmhTfxlK1kG50zwtXfetjBl
	 h9BNNw8XCTnMELZy47pvjIkPOre15cOscbbe1qakMzyoHEFsh180IAKUXf1cZYo+B7
	 toYBV6aUYdS/4bafp9a/I2fMlI8duE8AfPet3TqXyRk06APQ8tVsJX2PieYXqwywt4
	 UidGsswYCHv5A==
Received: by bkemail.birger-koblitz.de (Postfix, from userid 109)
	id 2D5E04A1E3; Thu, 17 Dec 2026 12:52:15 +0000 (UTC)
X-Spam-Level: 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1797511931;
	bh=aed3nNtcfSoBOa1RfIgvvLC72xczuvAoBkOpu0s0dNc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=miIAcW/V+g2Mf2GYRAYjmq2/JVgMxo0bOb/CQZSE+pqzY19AUsnsAkheCmWAr1jex
	 so8Lp2wDbXIM1qn+1ziNkgdwaZrUw8iSSCXXMrJBt0MLmSmMo5lTjP14+c9X1i02yF
	 95OUdXcuPY00i24Q29djgZyd9IMjzFjuW3inEUU4kMA5n7S81RzNP4Wi+GET9RJ//Y
	 901Aold4tsVtookf7Re+MG9nGbIPJSLorEtFrhX+4Wbxfx6ZL4fMhFezDBBHgqTvf/
	 tmh6ZcbffFqVq4bSTPvkFXCpPf9YrNFKv1izxtXqxqDR+W+rd8MJqe0tIjd/tuNd41
	 cx3oTkB6Yl3Vw==
Received: from AMDDesktop.lan (unknown [IPv6:2a00:6020:47a3:e800:271c:c6c5:9fde:77cb])
	by bkemail.birger-koblitz.de (Postfix) with ESMTPSA id 4EAA64A1D4;
	Thu, 17 Dec 2026 12:52:11 +0000 (UTC)
From: Birger Koblitz <mail@birger-koblitz.de>
Date: Thu, 17 Dec 2026 13:51:57 +0100
Subject: [PATCH net-next v8 2/2] net: usb: ax88179: Support NETIF_F_RXFCS
 and NETIF_F_RXALL on AX88179A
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
Message-Id: <20261217-fcs-v8-2-ff94e9fd3421@birger-koblitz.de>
References: <20261217-fcs-v8-0-ff94e9fd3421@birger-koblitz.de>
In-Reply-To: <20261217-fcs-v8-0-ff94e9fd3421@birger-koblitz.de>
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-usb@vger.kernel.org, 
 Benjamin Larsson <benjamin.larsson@genexis.eu>, 
 Birger Koblitz <mail@birger-koblitz.de>
X-Mailer: b4 0.14.2

Add NETIF_F_RXFCS and NETIF_F_RXALL features for
the AX88179A and take a trailing FCS into account for MTU
verification when checking packet length in rx_fixup().

In order to update AX_RX_CTL via ax88179_data->rxctl,
writes to rxctl are protected by rx_ctl_lock.

ax88179_set_multicast() now uses deferred work instead of
ax88179_write_cmd_async() in order to be able to lock the
update of rxctl. Since ax88179_write_cmd_async() is no longer
called at all, it is removed.

Count dropped packets and those with incorrect FCS.

Suggested-by: Benjamin Larsson <benjamin.larsson@genexis.eu>
Signed-off-by: Birger Koblitz <mail@birger-koblitz.de>
---
 drivers/net/usb/ax88179_178a.c     |  9 +++++
 drivers/net/usb/ax88179_lib.c      | 56 +++++++++++++++++--------------
 drivers/net/usb/ax88179_lib.h      |  7 ++--
 drivers/net/usb/ax88179a_devices.c | 69 +++++++++++++++++++++++++++++++++++---
 4 files changed, 108 insertions(+), 33 deletions(-)

diff --git a/drivers/net/usb/ax88179_178a.c b/drivers/net/usb/ax88179_178a.c
index 88dce368eacfeee5df4062ff277041427f6ff475..7393610924ab39446916e56e8a5a3553f96ae41f 100644
--- a/drivers/net/usb/ax88179_178a.c
+++ b/drivers/net/usb/ax88179_178a.c
@@ -84,6 +84,7 @@ static int ax88179_suspend(struct usb_interface *intf, pm_message_t message)
 	u16 tmp16;
 	u8 tmp8;
 
+	cancel_work_sync(&priv->set_multicast);
 	ax88179_set_pm_mode(dev, true);
 
 	usbnet_suspend(intf, message);
@@ -684,6 +685,10 @@ static int ax88179_bind(struct usbnet *dev, struct usb_interface *intf)
 
 	dev->driver_priv = ax179_data;
 	mutex_init(&ax179_data->medium_status_mutex);
+	mutex_init(&ax179_data->reg_update_sync_mutex);
+	ax179_data->dev = dev;
+	spin_lock_init(&ax179_data->rx_ctl_lock);
+	INIT_WORK(&ax179_data->set_multicast, ax88179_deferred_multicast_write);
 
 	ax179_data->resume = ax88179_resume;
 	ax179_data->suspend = ax88179_suspend;
@@ -738,6 +743,8 @@ static void ax88179_unbind(struct usbnet *dev, struct usb_interface *intf)
 	struct ax88179_data *ax179_data = dev->driver_priv;
 	u16 tmp16;
 
+	cancel_work_sync(&ax179_data->set_multicast);
+
 	/* Configure RX control register => stop operation */
 	tmp16 = AX_RX_CTL_STOP;
 	ax88179_write_cmd(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, 2, &tmp16);
@@ -1111,8 +1118,10 @@ static int ax88179_net_reset(struct usbnet *dev)
 
 static int ax88179_stop(struct usbnet *dev)
 {
+	struct ax88179_data *ax179_data = dev->driver_priv;
 	u16 tmp16;
 
+	cancel_work_sync(&ax179_data->set_multicast);
 	ax88179_read_cmd(dev, AX_ACCESS_MAC, AX_MEDIUM_STATUS_MODE,
 			 2, 2, &tmp16);
 	tmp16 &= ~AX_MEDIUM_RECEIVE_EN;
diff --git a/drivers/net/usb/ax88179_lib.c b/drivers/net/usb/ax88179_lib.c
index 8b9fafb7139a4cdad2a88916dd3452d2971f5585..dbaa6f4751ad6861b51231804eafef2c92585572 100644
--- a/drivers/net/usb/ax88179_lib.c
+++ b/drivers/net/usb/ax88179_lib.c
@@ -67,24 +67,6 @@ static int __ax88179_write_cmd(struct usbnet *dev, u8 cmd, u16 value,
 	return ret;
 }
 
-void ax88179_write_cmd_async(struct usbnet *dev, u8 cmd, u16 value,
-			     u16 index, u16 size, void *data)
-{
-	u16 buf;
-
-	if (size == 2) {
-		buf = *((u16 *)data);
-		cpu_to_le16s(&buf);
-		usbnet_write_cmd_async(dev, cmd, USB_DIR_OUT | USB_TYPE_VENDOR |
-				       USB_RECIP_DEVICE, value, index, &buf,
-				       size);
-	} else {
-		usbnet_write_cmd_async(dev, cmd, USB_DIR_OUT | USB_TYPE_VENDOR |
-				       USB_RECIP_DEVICE, value, index, data,
-				       size);
-	}
-}
-
 int ax88179_read_cmd(struct usbnet *dev, u8 cmd, u16 value, u16 index,
 		     u16 size, void *data)
 {
@@ -347,6 +329,29 @@ int ax88179_set_eeprom(struct net_device *net, struct ethtool_eeprom *eeprom, u8
 	return ret;
 }
 
+void ax88179_deferred_multicast_write(struct work_struct *param)
+{
+	struct ax88179_data *data = container_of(param, struct ax88179_data, set_multicast);
+	struct usbnet *dev = data->dev;
+	u8 m_filter[AX_MCAST_FLTSIZE];
+
+	mutex_lock(&data->reg_update_sync_mutex);
+	if (usb_autopm_get_interface(dev->intf) < 0)
+		goto out;
+
+	spin_lock(&data->rx_ctl_lock);
+	memcpy(m_filter, dev->data, AX_MCAST_FLTSIZE);
+	spin_unlock(&data->rx_ctl_lock);
+	ax88179_write_cmd(dev, AX_ACCESS_MAC, AX_MULFLTARY,
+			  AX_MCAST_FLTSIZE, AX_MCAST_FLTSIZE, m_filter);
+
+	ax88179_write_u16(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, READ_ONCE(data->rxctl));
+
+	usb_autopm_put_interface(dev->intf);
+out:
+	mutex_unlock(&data->reg_update_sync_mutex);
+}
+
 void ax88179_set_multicast(struct net_device *net)
 {
 	struct usbnet *dev = netdev_priv(net);
@@ -356,9 +361,10 @@ void ax88179_set_multicast(struct net_device *net)
 
 	data = dev->driver_priv;
 
+	spin_lock_bh(&data->rx_ctl_lock);
 	if (data->chip_version >= AX_VERSION_AX88179A) {
 		rxctl = READ_ONCE(data->rxctl);
-		rxctl &= ~(AX_RX_CTL_IPE | AX_RX_CTL_DROPCRCERR | AX_RX_CTL_PRO |
+		rxctl &= ~(AX_RX_CTL_IPE | AX_RX_CTL_PRO |
 			AX_RX_CTL_AMALL | AX_RX_CTL_AM);
 		if (data->chip_version == AX_VERSION_AX88279)
 			rxctl |= AX_RX_CTL_DROPCRCERR;
@@ -367,7 +373,6 @@ void ax88179_set_multicast(struct net_device *net)
 	}
 	if (data->ip_align)
 		rxctl |= AX_RX_CTL_IPE;
-
 	if (net->flags & IFF_PROMISC) {
 		rxctl |= AX_RX_CTL_PRO;
 	} else if (net->flags & IFF_ALLMULTI ||
@@ -389,16 +394,15 @@ void ax88179_set_multicast(struct net_device *net)
 			*(m_filter + (crc_bits >> 3)) |= (1 << (crc_bits & 7));
 		}
 
-		ax88179_write_cmd_async(dev, AX_ACCESS_MAC, AX_MULFLTARY,
-					AX_MCAST_FLTSIZE, AX_MCAST_FLTSIZE,
-					m_filter);
-
 		rxctl |= AX_RX_CTL_AM;
 	}
 
 	WRITE_ONCE(data->rxctl, rxctl);
-	ax88179_write_cmd_async(dev, AX_ACCESS_MAC, AX_RX_CTL,
-				2, 2, &data->rxctl);
+
+	spin_unlock_bh(&data->rx_ctl_lock);
+
+	/* defer register writes to a sleepable context */
+	schedule_work(&data->set_multicast);
 }
 
 int ax88179_set_features(struct net_device *net, netdev_features_t features)
diff --git a/drivers/net/usb/ax88179_lib.h b/drivers/net/usb/ax88179_lib.h
index 401c0bed3d28b4b94f0a0cad7509cd7087ef0639..0473097df2ea2ea14bbc02a46d5c8fd39b16dbc3 100644
--- a/drivers/net/usb/ax88179_lib.h
+++ b/drivers/net/usb/ax88179_lib.h
@@ -292,6 +292,8 @@ enum ax_chip_version {
 
 struct ax88179_data {
 	struct mutex medium_status_mutex;  /* protect AX_MEDIUM_STATUS_MODE */
+	spinlock_t rx_ctl_lock;  /* protect AX_RX_CTL shadow */
+	struct mutex reg_update_sync_mutex;  /* protect against register write races */
 	u8  eee_enabled;
 	u8  eee_active;
 	u16 rxctl;
@@ -315,6 +317,8 @@ struct ax88179_data {
 	struct phy_device *phydev;
 	struct phylink *phylink;
 	struct phylink_config phylink_config;
+	struct usbnet *dev;
+	struct work_struct set_multicast;
 	int (*resume)(struct usb_interface *intf);
 	int (*suspend)(struct usb_interface *intf, pm_message_t message);
 };
@@ -333,8 +337,6 @@ int __ax88179_read_cmd(struct usbnet *dev, u8 cmd, u16 value, u16 index, u16 siz
 int ax88179_read_cmd(struct usbnet *dev, u8 cmd, u16 value, u16 index, u16 size, void *data);
 int ax88179_write_cmd(struct usbnet *dev, u8 cmd, u16 value, u16 index, u16 size,
 		      const void *data);
-void ax88179_write_cmd_async(struct usbnet *dev, u8 cmd, u16 value, u16 index,
-			     u16 size, void *data);
 int ax88179_write_u16(struct usbnet *dev, u8 cmd, u16 value, u16 index, u16 data);
 int ax88179_write_u8(struct usbnet *dev, u8 cmd, u16 value, u16 index, u8 data);
 int ax88179_mdio_read(struct net_device *netdev, int phy_id, int loc);
@@ -352,6 +354,7 @@ int ax88179_change_mtu(struct net_device *net, int new_mtu);
 int ax88179_set_mac_addr(struct net_device *net, void *p);
 int ax88179_suspend_wrapper(struct usb_interface *intf, pm_message_t message);
 int ax88179_resume_wrapper(struct usb_interface *intf);
+void ax88179_deferred_multicast_write(struct work_struct *param);
 
 extern const struct driver_info ax88179a_info;
 extern const struct driver_info ax88772d_info;
diff --git a/drivers/net/usb/ax88179a_devices.c b/drivers/net/usb/ax88179a_devices.c
index 7192674690749bcf2953d774630e8de32ed5c386..46a34acb932f74f5a906d9775083564c48421719 100644
--- a/drivers/net/usb/ax88179a_devices.c
+++ b/drivers/net/usb/ax88179a_devices.c
@@ -600,9 +600,11 @@ static void ax88179a_mac_link_up(struct phylink_config *config,
 	if (dev->net->mtu > 1500)
 		mode |= AX_MEDIUM_JUMBO_EN;
 	ax88179_write_u16(dev, AX_ACCESS_MAC, AX_MEDIUM_STATUS_MODE, 2, mode);
+	mutex_unlock(&ax179_data->medium_status_mutex);
 
+	mutex_lock(&ax179_data->reg_update_sync_mutex);
 	ax88179_write_u16(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, READ_ONCE(ax179_data->rxctl));
-	mutex_unlock(&ax179_data->medium_status_mutex);
+	mutex_unlock(&ax179_data->reg_update_sync_mutex);
 
 	ax88179_write_u8(dev, AX_ACCESS_MAC, AX88179A_MAC_PATH, 1,
 			 AX_MAC_RX_PATH_READY | AX_MAC_TX_PATH_READY);
@@ -717,10 +719,12 @@ static int ax88179a_mii_ioctl(struct net_device *net, struct ifreq *rq, int cmd)
 static int ax88179a_set_features(struct net_device *net, netdev_features_t features)
 {
 	struct usbnet *dev = netdev_priv(net);
+	struct ax88179_data *ax179_data;
 	netdev_features_t changed;
 	int ret;
 	u8 tmp;
 
+	ax179_data = dev->driver_priv;
 	changed = net->features ^ features;
 
 	ret = ax88179_set_features(net, features);
@@ -780,6 +784,29 @@ static int ax88179a_set_features(struct net_device *net, netdev_features_t featu
 		if (ret < 0)
 			return ret;
 	}
+
+	if (changed & (NETIF_F_RXFCS | NETIF_F_RXALL)) {
+		u16 rxctl;
+
+		mutex_lock(&ax179_data->reg_update_sync_mutex);
+		spin_lock(&ax179_data->rx_ctl_lock);
+		rxctl = READ_ONCE(ax179_data->rxctl);
+		if (features & (NETIF_F_RXFCS | NETIF_F_RXALL))
+			rxctl |= AX_RX_CTL_DROPCRCERR; /* Do not remove FCS from frame */
+		else
+			rxctl &= ~AX_RX_CTL_DROPCRCERR;
+		WRITE_ONCE(ax179_data->rxctl, rxctl);
+		spin_unlock(&ax179_data->rx_ctl_lock);
+
+		if (!netif_running(net))
+			rxctl &= ~AX_RX_CTL_START;
+		ret = ax88179_write_u16(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, rxctl);
+		mutex_unlock(&ax179_data->reg_update_sync_mutex);
+
+		if (ret < 0)
+			return ret;
+	}
+
 	return 0;
 }
 
@@ -822,6 +849,10 @@ static int ax88179a_bind(struct usbnet *dev, struct usb_interface *intf)
 
 	dev->driver_priv = ax179_data;
 	mutex_init(&ax179_data->medium_status_mutex);
+	mutex_init(&ax179_data->reg_update_sync_mutex);
+	ax179_data->dev = dev;
+	spin_lock_init(&ax179_data->rx_ctl_lock);
+	INIT_WORK(&ax179_data->set_multicast, ax88179_deferred_multicast_write);
 
 	ret = ax88179_read_cmd(dev, AX_ACCESS_MAC, AX_CHIP_STATUS,
 			       1, 1, &ax179_data->chip_version);
@@ -852,8 +883,8 @@ static int ax88179a_bind(struct usbnet *dev, struct usb_interface *intf)
 		    ax179_data->fw_version[2], ax179_data->fw_version[3]);
 
 	/* The AX88279 requires both the AX_RX_CTL_IPE and AX_RX_CTL_DROPCRCERR
-	 * bits set in AX_RX_CTL for creating correct RX-URBs. AX_RX_CTL_DROPCRCERR
-	 * is anyway set for all chips, make sure AX_RX_CTL_IPE is set via ip_align.
+	 * bits set in AX_RX_CTL for creating correct RX-URBs. Make sure
+	 * AX_RX_CTL_IPE is set via ip_align.
 	 * Also configure eeprom access parameters.
 	 */
 	if (ax179_data->chip_version == AX_VERSION_AX88279) {
@@ -894,6 +925,9 @@ static int ax88179a_bind(struct usbnet *dev, struct usb_interface *intf)
 	dev->net->vlan_features = NETIF_F_SG | NETIF_F_IP_CSUM |
 				  NETIF_F_IPV6_CSUM | NETIF_F_RXCSUM | NETIF_F_TSO;
 
+	if (ax179_data->chip_version == AX_VERSION_AX88179A)
+		dev->net->hw_features |= NETIF_F_RXFCS | NETIF_F_RXALL;
+
 	netif_set_tso_max_size(dev->net, 16384);
 
 	/* Enable Transmission of Link Speed byte in interrupt URB */
@@ -944,6 +978,8 @@ static void ax88179a_unbind(struct usbnet *dev, struct usb_interface *intf)
 {
 	struct ax88179_data *ax179_data = dev->driver_priv;
 
+	cancel_work_sync(&ax179_data->set_multicast);
+
 	/* Configure RX control register => stop operation */
 	ax88179_write_u16(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, AX_RX_CTL_STOP);
 
@@ -1039,9 +1075,14 @@ static int ax88179a_rx_fixup(struct usbnet *dev, struct sk_buff *skb)
 	pkt_end = 0;
 	while (pkt_cnt--) {
 		u64 pkt_desc = get_unaligned_le64(pkt_desc_ptr);
+		netdev_features_t features = dev->net->features;
 		u32 pkt_len_plus_padd;
+		u32 fcs_trailer = 0;
 		u32 pkt_len;
 
+		if (features & (NETIF_F_RXFCS | NETIF_F_RXALL))
+			fcs_trailer = ETH_FCS_LEN;
+
 		pkt_len = FIELD_GET(AX179A_RX_PD_LEN, pkt_desc);
 		pkt_len -= (ax179_data->ip_align ? 2 : 0);
 		pkt_len_plus_padd = ((pkt_len + 7 + (ax179_data->ip_align ? 2 : 0)) & 0x7FFF8);
@@ -1050,10 +1091,20 @@ static int ax88179a_rx_fixup(struct usbnet *dev, struct sk_buff *skb)
 		if (pkt_end > hdr_off || (pkt_cnt == 0 && pkt_end != hdr_off))
 			goto err;
 
-		if (pkt_desc & AX179A_RX_PD_DROP || !(pkt_desc & AX179A_RX_PD_RX_OK) ||
-		    pkt_len > (dev->hard_mtu + AX179A_RX_HW_PAD) || pkt_len < 2 + ETH_HLEN) {
+		if (!(pkt_desc & AX179A_RX_PD_RX_OK)) {
+			dev->net->stats.rx_crc_errors++;
+			dev->net->stats.rx_errors++;
+		}
+
+		if (((pkt_desc & AX179A_RX_PD_DROP || !(pkt_desc & AX179A_RX_PD_RX_OK)) &&
+		     !(features & NETIF_F_RXALL)) ||
+		    pkt_len > dev->hard_mtu + AX179A_RX_HW_PAD + fcs_trailer ||
+		    pkt_len < 2 + ETH_HLEN + fcs_trailer) {
 			skb_pull(skb, pkt_len_plus_padd);
 
+			if (pkt_desc & AX179A_RX_PD_DROP)
+				dev->net->stats.rx_dropped++;
+
 			/* Next RX Packet Descriptor */
 			pkt_desc_ptr++;
 			continue;
@@ -1063,6 +1114,9 @@ static int ax88179a_rx_fixup(struct usbnet *dev, struct sk_buff *skb)
 		if (!ax_skb)
 			goto err;
 
+		if (!(features & NETIF_F_RXFCS))
+			pkt_len -= fcs_trailer;
+
 		skb_put(ax_skb, pkt_len);
 		memcpy(ax_skb->data, skb->data + (ax179_data->ip_align ? AX179A_RX_HW_PAD : 0),
 		       pkt_len);
@@ -1216,6 +1270,7 @@ static int ax88179a_reset(struct usbnet *dev)
 	ax88179_write_u8(dev, AX_ACCESS_MAC, AX_TXCOE_CTL, 1, *tmp);
 
 	/* Configure RX control register => start operation */
+	spin_lock(&ax179_data->rx_ctl_lock);
 	rxctl = AX_RX_CTL_START | AX_RX_CTL_AP | AX_RX_CTL_AMALL | AX_RX_CTL_AB;
 	if (ax179_data->chip_version == AX_VERSION_AX88279)
 		rxctl |= AX_RX_CTL_DROPCRCERR;
@@ -1223,7 +1278,10 @@ static int ax88179a_reset(struct usbnet *dev)
 		rxctl |= AX_RX_CTL_IPE;
 	if (dev->net->flags & IFF_PROMISC)
 		rxctl |= AX_RX_CTL_PRO;
+	if (dev->net->features & (NETIF_F_RXFCS | NETIF_F_RXALL))
+		rxctl |= AX_RX_CTL_DROPCRCERR;
 	WRITE_ONCE(ax179_data->rxctl, rxctl);
+	spin_unlock(&ax179_data->rx_ctl_lock);
 	ax88179_write_u16(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, rxctl);
 
 	if (ax179_data->chip_version < AX_VERSION_AX88179A)
@@ -1262,6 +1320,7 @@ static int ax88179a_stop(struct usbnet *dev)
 	struct ax88179_data *ax179_data = dev->driver_priv;
 	u16 reg16 = 0;
 
+	cancel_work_sync(&ax179_data->set_multicast);
 	phylink_stop(ax179_data->phylink);
 
 	ax88179_read_cmd(dev, AX_ACCESS_MAC, AX_MEDIUM_STATUS_MODE, 2, 2, &reg16);

-- 
2.47.3

