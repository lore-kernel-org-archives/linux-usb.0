Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.97.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398179;
	b=cYd7sI7dwiPTCHuxbEiaPEWpbqOu/fYhU9nIaiqx0yLs2zFKCYHimV7Jk6Fq53b7WY7V
	 iC9dFeGEOXTaCqCUoVFOO2bh2gAT86v+NbIcAsk6pbDk5XQMZl+EmW8/aknTyX1RHQQNc
	 S5AXZlvv1eaiRSMY3fq3KsIl/0smBR7mPA8ZEjF21FEsQHUWF3GLBZuuk45aquLrGZEPK
	 urX1+UhDcUvFO/XryDvr7XYIclXbOIODsyP50wBEcoAAtPjnrV3nwBXyglTFSi2Iwvity
	 TVJkCqZwj45Jl05tj9JVXRM0nffq/IMwmHkQ2d2EAiI4DJTncPHgTHN4F84TpNnKbmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398179;
	h=DMARC-Filter:DKIM-Signature:Received:X-Spam-Checker-Version:
	 X-Spam-Level:X-Spam-Status:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=lmBr7wVsJa41gUVQv6qddnNly2PnlQrikApifLeS3UQ=;
	b=s+1l3mywSWEbXUg+d0/CaWLWoLopxJ3xxky0oUMfa37G0mkVy4gh++g+TLuwxQGX09RL
	 x6pAfYMXpmyUQU5G6QO3VbifPM32vEaJMQ1L6Fz2CSCVZtHZmmUZwiwhtwyHBKSEN3pF9
	 o7asQzE6FlspnMvo5+3YRozRMx24codUadrvIn0aaTWtbO25ZqJD7EvAhAiCuo5I4Hime
	 ixBZjDmNTNxSC2ijDVpZenZTkU3Tt+afYpfdQ3QGxrZJ7i6VAe1xxxSavvR2r1kMGP1Ag
	 G/ytK5WuwRoOf7A22mkOo1+/XjjlrclW933T+0Wb4axfOayAqIhd8cSe5kd57SbvfTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=birger-koblitz.de;
	spf=pass smtp.mailfrom=birger-koblitz.de;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=kWdMFGYV;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=I+dauvdH;
	arc=none smtp.remote-ip=23.88.97.239
Received: from bkemail.birger-koblitz.de (bkemail.birger-koblitz.de [23.88.97.239])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 724E6606A337;
	Wed, 16 Dec 2026 05:16:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 724E6606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=kWdMFGYV;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=I+dauvdH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1797398176;
	bh=P/itkkylHPt4LUE/j5polBC28RFcZixcjeDS4Itvgrs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=kWdMFGYV4h98mowtAYrgG2QikaUOx/BdyMe6UsC/5xDHPta1ngWAkQszRCPcX67zR
	 sEwn1PhaD6/yVUaG6fWvbG46m+ASsQdVrs8Jvha70q5ObqSQXh+JeE+eKCUzJeIsx/
	 fhHoHBtVQB6wDLeoy8eQXs5WfcvN12oa3a0osUXYln4HHQhSFhoeOccJppwxrRqTEu
	 gjmgEkIz5SAhvLsgxPEpBnuC+DTKayvO0et4K/zCiTisBB+h8JfJd3Kem9hiYviDOt
	 eGr4k5WF3BxLGsV51ech+APRG3gDQ805wI5PlrfLnXT1qq590g7KDPS0ts9vs6HCv8
	 FDA8zcPvpzDvw==
Received: by bkemail.birger-koblitz.de (Postfix, from userid 109)
	id D5D7D4A1AF; Wed, 16 Dec 2026 05:16:16 +0000 (UTC)
X-Spam-Level: 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1797398174;
	bh=P/itkkylHPt4LUE/j5polBC28RFcZixcjeDS4Itvgrs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=I+dauvdHdGuWRYxneJOQMhnx3g4VmtDR/rqdvJpkc4uf7kxIG3xo/5KZYDGUBnGjp
	 /i2yCtOHNbF47gedXOEuxUqiGS+w3NFY9lLnpKANKAolFROWTaOiFEeC2+HjSywjXm
	 Qd1rKurJCLspEAQfgh3kEzqKjoW+hj+6kNle9tRdNYkXCEm4eWcFrlzzs5Cx+dN5O3
	 wZpYLlTjL9sjCTS42doNVoTalwOGBLFoc6JMG0mM6hQv5m5xa4bEZp5SMUad5jV6Tr
	 z83gJMXoLD0UDSme5jeulTzYJh1uk7VaNCJ3L3YwJVVZz1nkgbqC7i227YywOFt5ap
	 4Op8ZbcScobVw==
Received: from AMDDesktop.lan (unknown [IPv6:2a00:6020:47a3:e800:271c:c6c5:9fde:77cb])
	by bkemail.birger-koblitz.de (Postfix) with ESMTPSA id 8B0814A1A5;
	Wed, 16 Dec 2026 05:16:14 +0000 (UTC)
From: Birger Koblitz <mail@birger-koblitz.de>
Date: Wed, 16 Dec 2026 06:15:37 +0100
Subject: [PATCH net-next v7 2/2] net: usb: ax88179: Support NETIF_F_RXFCS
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
Message-Id: <20261216-fcs-v7-2-a6a4e379126a@birger-koblitz.de>
References: <20261216-fcs-v7-0-a6a4e379126a@birger-koblitz.de>
In-Reply-To: <20261216-fcs-v7-0-a6a4e379126a@birger-koblitz.de>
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
 drivers/net/usb/ax88179_178a.c     |  8 +++++
 drivers/net/usb/ax88179_lib.c      | 59 +++++++++++++++++++---------------
 drivers/net/usb/ax88179_lib.h      |  6 ++--
 drivers/net/usb/ax88179a_devices.c | 66 +++++++++++++++++++++++++++++++++++---
 4 files changed, 106 insertions(+), 33 deletions(-)

diff --git a/drivers/net/usb/ax88179_178a.c b/drivers/net/usb/ax88179_178a.c
index 88dce368eacfeee5df4062ff277041427f6ff475..010502bfd1217e08d4aea7ba82378882f6308e20 100644
--- a/drivers/net/usb/ax88179_178a.c
+++ b/drivers/net/usb/ax88179_178a.c
@@ -84,6 +84,7 @@ static int ax88179_suspend(struct usb_interface *intf, pm_message_t message)
 	u16 tmp16;
 	u8 tmp8;
 
+	cancel_work_sync(&priv->set_multicast);
 	ax88179_set_pm_mode(dev, true);
 
 	usbnet_suspend(intf, message);
@@ -684,6 +685,9 @@ static int ax88179_bind(struct usbnet *dev, struct usb_interface *intf)
 
 	dev->driver_priv = ax179_data;
 	mutex_init(&ax179_data->medium_status_mutex);
+	ax179_data->dev = dev;
+	spin_lock_init(&ax179_data->rx_ctl_lock);
+	INIT_WORK(&ax179_data->set_multicast, ax88179_deferred_multicast_write);
 
 	ax179_data->resume = ax88179_resume;
 	ax179_data->suspend = ax88179_suspend;
@@ -738,6 +742,8 @@ static void ax88179_unbind(struct usbnet *dev, struct usb_interface *intf)
 	struct ax88179_data *ax179_data = dev->driver_priv;
 	u16 tmp16;
 
+	cancel_work_sync(&ax179_data->set_multicast);
+
 	/* Configure RX control register => stop operation */
 	tmp16 = AX_RX_CTL_STOP;
 	ax88179_write_cmd(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, 2, &tmp16);
@@ -1111,8 +1117,10 @@ static int ax88179_net_reset(struct usbnet *dev)
 
 static int ax88179_stop(struct usbnet *dev)
 {
+	struct ax88179_data *ax179_data = dev->driver_priv;
 	u16 tmp16;
 
+	cancel_work_sync(&ax179_data->set_multicast);
 	ax88179_read_cmd(dev, AX_ACCESS_MAC, AX_MEDIUM_STATUS_MODE,
 			 2, 2, &tmp16);
 	tmp16 &= ~AX_MEDIUM_RECEIVE_EN;
diff --git a/drivers/net/usb/ax88179_lib.c b/drivers/net/usb/ax88179_lib.c
index 8b9fafb7139a4cdad2a88916dd3452d2971f5585..e259c1bb61bcc53a83079191df48b778d1b36ec9 100644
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
@@ -347,6 +329,32 @@ int ax88179_set_eeprom(struct net_device *net, struct ethtool_eeprom *eeprom, u8
 	return ret;
 }
 
+void ax88179_deferred_multicast_write(struct work_struct *param)
+{
+	struct ax88179_data *data = container_of(param, struct ax88179_data, set_multicast);
+	struct usbnet *dev = data->dev;
+	u8 m_filter[AX_MCAST_FLTSIZE];
+	int locked;
+
+	/* Function can be called from context where RTNL is already held */
+	locked = rtnl_trylock();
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
+	if (locked)
+		rtnl_unlock();
+}
+
 void ax88179_set_multicast(struct net_device *net)
 {
 	struct usbnet *dev = netdev_priv(net);
@@ -356,9 +364,10 @@ void ax88179_set_multicast(struct net_device *net)
 
 	data = dev->driver_priv;
 
+	spin_lock_bh(&data->rx_ctl_lock);
 	if (data->chip_version >= AX_VERSION_AX88179A) {
 		rxctl = READ_ONCE(data->rxctl);
-		rxctl &= ~(AX_RX_CTL_IPE | AX_RX_CTL_DROPCRCERR | AX_RX_CTL_PRO |
+		rxctl &= ~(AX_RX_CTL_IPE | AX_RX_CTL_PRO |
 			AX_RX_CTL_AMALL | AX_RX_CTL_AM);
 		if (data->chip_version == AX_VERSION_AX88279)
 			rxctl |= AX_RX_CTL_DROPCRCERR;
@@ -367,7 +376,6 @@ void ax88179_set_multicast(struct net_device *net)
 	}
 	if (data->ip_align)
 		rxctl |= AX_RX_CTL_IPE;
-
 	if (net->flags & IFF_PROMISC) {
 		rxctl |= AX_RX_CTL_PRO;
 	} else if (net->flags & IFF_ALLMULTI ||
@@ -389,16 +397,15 @@ void ax88179_set_multicast(struct net_device *net)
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
index 401c0bed3d28b4b94f0a0cad7509cd7087ef0639..5f51b8d690de1aa7c19fa515f76f9c3c0bf8e4e6 100644
--- a/drivers/net/usb/ax88179_lib.h
+++ b/drivers/net/usb/ax88179_lib.h
@@ -292,6 +292,7 @@ enum ax_chip_version {
 
 struct ax88179_data {
 	struct mutex medium_status_mutex;  /* protect AX_MEDIUM_STATUS_MODE */
+	spinlock_t rx_ctl_lock;  /* protect AX_RX_CTL shadow */
 	u8  eee_enabled;
 	u8  eee_active;
 	u16 rxctl;
@@ -315,6 +316,8 @@ struct ax88179_data {
 	struct phy_device *phydev;
 	struct phylink *phylink;
 	struct phylink_config phylink_config;
+	struct usbnet *dev;
+	struct work_struct set_multicast;
 	int (*resume)(struct usb_interface *intf);
 	int (*suspend)(struct usb_interface *intf, pm_message_t message);
 };
@@ -333,8 +336,6 @@ int __ax88179_read_cmd(struct usbnet *dev, u8 cmd, u16 value, u16 index, u16 siz
 int ax88179_read_cmd(struct usbnet *dev, u8 cmd, u16 value, u16 index, u16 size, void *data);
 int ax88179_write_cmd(struct usbnet *dev, u8 cmd, u16 value, u16 index, u16 size,
 		      const void *data);
-void ax88179_write_cmd_async(struct usbnet *dev, u8 cmd, u16 value, u16 index,
-			     u16 size, void *data);
 int ax88179_write_u16(struct usbnet *dev, u8 cmd, u16 value, u16 index, u16 data);
 int ax88179_write_u8(struct usbnet *dev, u8 cmd, u16 value, u16 index, u8 data);
 int ax88179_mdio_read(struct net_device *netdev, int phy_id, int loc);
@@ -352,6 +353,7 @@ int ax88179_change_mtu(struct net_device *net, int new_mtu);
 int ax88179_set_mac_addr(struct net_device *net, void *p);
 int ax88179_suspend_wrapper(struct usb_interface *intf, pm_message_t message);
 int ax88179_resume_wrapper(struct usb_interface *intf);
+void ax88179_deferred_multicast_write(struct work_struct *param);
 
 extern const struct driver_info ax88179a_info;
 extern const struct driver_info ax88772d_info;
diff --git a/drivers/net/usb/ax88179a_devices.c b/drivers/net/usb/ax88179a_devices.c
index 7192674690749bcf2953d774630e8de32ed5c386..504ea617b23d37b7c411ba886a9cbb206b5d3cc0 100644
--- a/drivers/net/usb/ax88179a_devices.c
+++ b/drivers/net/usb/ax88179a_devices.c
@@ -600,9 +600,11 @@ static void ax88179a_mac_link_up(struct phylink_config *config,
 	if (dev->net->mtu > 1500)
 		mode |= AX_MEDIUM_JUMBO_EN;
 	ax88179_write_u16(dev, AX_ACCESS_MAC, AX_MEDIUM_STATUS_MODE, 2, mode);
+	mutex_unlock(&ax179_data->medium_status_mutex);
 
+	rtnl_lock();
 	ax88179_write_u16(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, READ_ONCE(ax179_data->rxctl));
-	mutex_unlock(&ax179_data->medium_status_mutex);
+	rtnl_unlock();
 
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
@@ -780,6 +784,27 @@ static int ax88179a_set_features(struct net_device *net, netdev_features_t featu
 		if (ret < 0)
 			return ret;
 	}
+
+	if (changed & (NETIF_F_RXFCS | NETIF_F_RXALL)) {
+		u16 rxctl;
+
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
+
+		if (ret < 0)
+			return ret;
+	}
+
 	return 0;
 }
 
@@ -822,6 +847,9 @@ static int ax88179a_bind(struct usbnet *dev, struct usb_interface *intf)
 
 	dev->driver_priv = ax179_data;
 	mutex_init(&ax179_data->medium_status_mutex);
+	ax179_data->dev = dev;
+	spin_lock_init(&ax179_data->rx_ctl_lock);
+	INIT_WORK(&ax179_data->set_multicast, ax88179_deferred_multicast_write);
 
 	ret = ax88179_read_cmd(dev, AX_ACCESS_MAC, AX_CHIP_STATUS,
 			       1, 1, &ax179_data->chip_version);
@@ -852,8 +880,8 @@ static int ax88179a_bind(struct usbnet *dev, struct usb_interface *intf)
 		    ax179_data->fw_version[2], ax179_data->fw_version[3]);
 
 	/* The AX88279 requires both the AX_RX_CTL_IPE and AX_RX_CTL_DROPCRCERR
-	 * bits set in AX_RX_CTL for creating correct RX-URBs. AX_RX_CTL_DROPCRCERR
-	 * is anyway set for all chips, make sure AX_RX_CTL_IPE is set via ip_align.
+	 * bits set in AX_RX_CTL for creating correct RX-URBs. Make sure
+	 * AX_RX_CTL_IPE is set via ip_align.
 	 * Also configure eeprom access parameters.
 	 */
 	if (ax179_data->chip_version == AX_VERSION_AX88279) {
@@ -894,6 +922,9 @@ static int ax88179a_bind(struct usbnet *dev, struct usb_interface *intf)
 	dev->net->vlan_features = NETIF_F_SG | NETIF_F_IP_CSUM |
 				  NETIF_F_IPV6_CSUM | NETIF_F_RXCSUM | NETIF_F_TSO;
 
+	if (ax179_data->chip_version == AX_VERSION_AX88179A)
+		dev->net->hw_features |= NETIF_F_RXFCS | NETIF_F_RXALL;
+
 	netif_set_tso_max_size(dev->net, 16384);
 
 	/* Enable Transmission of Link Speed byte in interrupt URB */
@@ -944,6 +975,8 @@ static void ax88179a_unbind(struct usbnet *dev, struct usb_interface *intf)
 {
 	struct ax88179_data *ax179_data = dev->driver_priv;
 
+	cancel_work_sync(&ax179_data->set_multicast);
+
 	/* Configure RX control register => stop operation */
 	ax88179_write_u16(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, AX_RX_CTL_STOP);
 
@@ -1039,9 +1072,14 @@ static int ax88179a_rx_fixup(struct usbnet *dev, struct sk_buff *skb)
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
@@ -1050,10 +1088,20 @@ static int ax88179a_rx_fixup(struct usbnet *dev, struct sk_buff *skb)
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
@@ -1063,6 +1111,9 @@ static int ax88179a_rx_fixup(struct usbnet *dev, struct sk_buff *skb)
 		if (!ax_skb)
 			goto err;
 
+		if (!(features & NETIF_F_RXFCS))
+			pkt_len -= fcs_trailer;
+
 		skb_put(ax_skb, pkt_len);
 		memcpy(ax_skb->data, skb->data + (ax179_data->ip_align ? AX179A_RX_HW_PAD : 0),
 		       pkt_len);
@@ -1216,6 +1267,7 @@ static int ax88179a_reset(struct usbnet *dev)
 	ax88179_write_u8(dev, AX_ACCESS_MAC, AX_TXCOE_CTL, 1, *tmp);
 
 	/* Configure RX control register => start operation */
+	spin_lock(&ax179_data->rx_ctl_lock);
 	rxctl = AX_RX_CTL_START | AX_RX_CTL_AP | AX_RX_CTL_AMALL | AX_RX_CTL_AB;
 	if (ax179_data->chip_version == AX_VERSION_AX88279)
 		rxctl |= AX_RX_CTL_DROPCRCERR;
@@ -1223,7 +1275,10 @@ static int ax88179a_reset(struct usbnet *dev)
 		rxctl |= AX_RX_CTL_IPE;
 	if (dev->net->flags & IFF_PROMISC)
 		rxctl |= AX_RX_CTL_PRO;
+	if (dev->net->features & (NETIF_F_RXFCS | NETIF_F_RXALL))
+		rxctl |= AX_RX_CTL_DROPCRCERR;
 	WRITE_ONCE(ax179_data->rxctl, rxctl);
+	spin_unlock(&ax179_data->rx_ctl_lock);
 	ax88179_write_u16(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, rxctl);
 
 	if (ax179_data->chip_version < AX_VERSION_AX88179A)
@@ -1262,6 +1317,7 @@ static int ax88179a_stop(struct usbnet *dev)
 	struct ax88179_data *ax179_data = dev->driver_priv;
 	u16 reg16 = 0;
 
+	cancel_work_sync(&ax179_data->set_multicast);
 	phylink_stop(ax179_data->phylink);
 
 	ax88179_read_cmd(dev, AX_ACCESS_MAC, AX_MEDIUM_STATUS_MODE, 2, 2, &reg16);

-- 
2.47.3

