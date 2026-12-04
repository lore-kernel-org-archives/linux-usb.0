Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.97.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796419325;
	b=ED/1JqBBcdJJdSOGelTME1EkbF6lKppakYDd3DDLekkiwMV0kTRS+Gfum4T/y4BY7gaT
	 e6RbRo68neTqbXa9etnKSl23l50chejxh2oXCdG82erV30Wzk5bLj+h6R+ly3sRcnsEPt
	 3564+3StBiEkLyh8UiOWOFFk1akEAvV/lwZUqU67+Wp6kuexwkfrtcRUAhbtP0a8yHX5N
	 9Gk4jQ0caRbibRM6mA9+az2QKP0vHdZSTy3mU/KoSnmZR9b5RRpmQp6o67MoAB0LJ5WuH
	 bb7CVOyKTRcQme00Pvj3kKP1v7gUsGoEGb52FdXyo9Sd/axjv3z73uEa1qX9quTKsVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419325;
	h=DMARC-Filter:DKIM-Signature:Received:X-Spam-Checker-Version:
	 X-Spam-Level:X-Spam-Status:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=bddV7hWOZvRHscQZKyOagDpabJm/cz1Z/LAKerKW3tM=;
	b=L+9RgFjIucTGLTLPHmOdl+yZ9SMEGazEe+TqSdrQvGdjXZ3py+bibrx6vXEaLJCfg9+3
	 HcfmcIUdkIhKIE7kMj4EIoS6aIpwKhW8J0kmsezXvpKdbJjibaFq8EPVF8u51Yp1rJOjj
	 OL7SWGfgjKoDB3e/eeb5oiz2sH2n8vVOyXqbuxUqpLPFaxSvcNTUBoFaP0LLG7gXSABQB
	 UmV2DTra+k2KnGQWqBEKwg/20kIIfLmE1M+hy6ya3oYTzPRp6dSM1rSx3Itwx7/NjlSQV
	 o/cNcIil1IZ9QGIn80pbxU1pHMh1kzWcAgpYT6knVFwZUV9vCL3wQBgLXpuLKtRXZ/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=birger-koblitz.de;
	spf=pass smtp.mailfrom=birger-koblitz.de;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=v9hQRd9x;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=qhlD+N6k;
	arc=none smtp.remote-ip=23.88.97.239
Received: from bkemail.birger-koblitz.de (bkemail.birger-koblitz.de [23.88.97.239])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BF33606A332;
	Fri,  4 Dec 2026 21:22:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BF33606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=v9hQRd9x;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=qhlD+N6k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1796419323;
	bh=SBu7bEf4gHaFo6wDkwKcdVWhGQNrpAPDANHNNZjFdig=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=v9hQRd9xWnhHDrqt1IXMACD6U4SzJNYFsLFJqyMgJB/ZHdjNI/g9Wbxd6hAzc5bJm
	 +TJ7+nFfz2G1WdeS8hNg+DoxabuRfJK88HNR3gbZDK7wSv//TKSYbfhm3lQBx4YYup
	 F7ZmqjW7xv6+RAOWriIx9whCoGFj3WKnxU1fsVOBIj5N2VWTvCshGYlu4OEvYtUmnQ
	 FkPVS+fumNkhkR3dKxN8VqCfNrFd+D0xE9FG/HUCJ+dHCvkwqsj8j3fjfFORyDcW/G
	 UUdKOuHquXTG5ZEy6Y+CnHLpUtagKwr+u5iovidAXzzPA+7mr6lX6EwCquqFziJ9XN
	 S1IeJKlFtv6uQ==
Received: by bkemail.birger-koblitz.de (Postfix, from userid 109)
	id 0B24A4A2C1; Fri,  4 Dec 2026 21:22:03 +0000 (UTC)
X-Spam-Level: 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1796419321;
	bh=SBu7bEf4gHaFo6wDkwKcdVWhGQNrpAPDANHNNZjFdig=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=qhlD+N6kSsNKdvyCOJsX9m/JI0086MkGzUmTqcGbHMjBs9qpLbmHKp/INuO0xwige
	 bBmP9dMalpIEXqafhIuLJe5fBZudBmFFHBBU0cQbnnXBVdwNWbZbbzdBbGZDAV4/0k
	 ULoUWpOwI+SAcajaHYl69z5gISA/MsmpdiCjnLM6zXs1q7Gr4qmwaA7FSQi4WQICvj
	 qsaFZM81XU6Dyg6dVh+AJqKB4IQX/Vt6ngzlQlyewLnu19DBC1nXFMcgkpmI6KhbG4
	 kXVCmXuMNfnG+WNGvVYiYAxU7SVi/VCLMBnaFj6VrfTgxnVmYDIq1v01YphSGOeiP2
	 EkphhRegKtU8g==
Received: from AMDDesktop.lan (unknown [IPv6:2a00:6020:47a3:e800:271c:c6c5:9fde:77cb])
	by bkemail.birger-koblitz.de (Postfix) with ESMTPSA id 4C2244A2B5;
	Fri,  4 Dec 2026 21:22:01 +0000 (UTC)
From: Birger Koblitz <mail@birger-koblitz.de>
Date: Fri, 04 Dec 2026 22:21:44 +0100
Subject: [PATCH net-next v4 2/2] net: usb: ax88179: Support NETIF_F_RXFCS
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
Message-Id: <20261204-fcs-v4-2-32773b612c81@birger-koblitz.de>
References: <20261204-fcs-v4-0-32773b612c81@birger-koblitz.de>
In-Reply-To: <20261204-fcs-v4-0-32773b612c81@birger-koblitz.de>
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

Count dropped packets and those with incorrect FCS.

Fixes: 7d573278f9a5 ("ax88179_178a: Add HW support for AX179A-based chips")
Suggested-by: Benjamin Larsson <benjamin.larsson@genexis.eu>
Signed-off-by: Birger Koblitz <mail@birger-koblitz.de>
---
 drivers/net/usb/ax88179_lib.c      |  4 ++-
 drivers/net/usb/ax88179_lib.h      |  1 +
 drivers/net/usb/ax88179a_devices.c | 53 +++++++++++++++++++++++++++++++++++---
 3 files changed, 53 insertions(+), 5 deletions(-)

diff --git a/drivers/net/usb/ax88179_lib.c b/drivers/net/usb/ax88179_lib.c
index 273c5946e16a159f5f392b822942e0d393d5075f..dc32660a2335935bc99776b68a5fd7604fa98728 100644
--- a/drivers/net/usb/ax88179_lib.c
+++ b/drivers/net/usb/ax88179_lib.c
@@ -356,6 +356,7 @@ void ax88179_set_multicast(struct net_device *net)
 
 	data = dev->driver_priv;
 
+	mutex_lock(&data->rx_ctl_mutex);
 	if (data->chip_version >= AX_VERSION_AX88179A) {
 		rxctl = READ_ONCE(data->rxctl);
 		rxctl &= ~(AX_RX_CTL_IPE | AX_RX_CTL_DROPCRCERR | AX_RX_CTL_PRO |
@@ -397,8 +398,9 @@ void ax88179_set_multicast(struct net_device *net)
 	}
 
 	WRITE_ONCE(data->rxctl, rxctl);
+	mutex_unlock(&data->rx_ctl_mutex);
 	ax88179_write_cmd_async(dev, AX_ACCESS_MAC, AX_RX_CTL,
-				2, 2, &data->rxctl);
+				2, 2, &rxctl);
 }
 
 int ax88179_set_features(struct net_device *net, netdev_features_t features)
diff --git a/drivers/net/usb/ax88179_lib.h b/drivers/net/usb/ax88179_lib.h
index 401c0bed3d28b4b94f0a0cad7509cd7087ef0639..a9e688424c1299f17d777b573db53c1ea81fdbfe 100644
--- a/drivers/net/usb/ax88179_lib.h
+++ b/drivers/net/usb/ax88179_lib.h
@@ -292,6 +292,7 @@ enum ax_chip_version {
 
 struct ax88179_data {
 	struct mutex medium_status_mutex;  /* protect AX_MEDIUM_STATUS_MODE */
+	struct mutex rx_ctl_mutex;  /* protect AX_RX_CTL */
 	u8  eee_enabled;
 	u8  eee_active;
 	u16 rxctl;
diff --git a/drivers/net/usb/ax88179a_devices.c b/drivers/net/usb/ax88179a_devices.c
index 78a804203202f7741eb62efd10c19253043a3708..9137f790ddaa61f6f741ba3f59ab24628bbd92af 100644
--- a/drivers/net/usb/ax88179a_devices.c
+++ b/drivers/net/usb/ax88179a_devices.c
@@ -601,7 +601,9 @@ static void ax88179a_mac_link_up(struct phylink_config *config,
 		mode |= AX_MEDIUM_JUMBO_EN;
 	ax88179_write_u16(dev, AX_ACCESS_MAC, AX_MEDIUM_STATUS_MODE, 2, mode);
 
+	mutex_lock(&ax179_data->rx_ctl_mutex);
 	ax88179_write_u16(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, READ_ONCE(ax179_data->rxctl));
+	mutex_unlock(&ax179_data->rx_ctl_mutex);
 	mutex_unlock(&ax179_data->medium_status_mutex);
 
 	ax88179_write_u8(dev, AX_ACCESS_MAC, AX88179A_MAC_PATH, 1,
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
@@ -780,6 +784,24 @@ static int ax88179a_set_features(struct net_device *net, netdev_features_t featu
 		if (ret < 0)
 			return ret;
 	}
+
+	if (changed & (NETIF_F_RXFCS | NETIF_F_RXALL)) {
+		u16 rxctl;
+
+		mutex_lock(&ax179_data->rx_ctl_mutex);
+		rxctl = READ_ONCE(ax179_data->rxctl);
+		if (features & (NETIF_F_RXFCS | NETIF_F_RXALL))
+			rxctl |= AX_RX_CTL_DROPCRCERR;
+		else
+			rxctl &= ~AX_RX_CTL_DROPCRCERR;
+		WRITE_ONCE(ax179_data->rxctl, rxctl);
+		ret = ax88179_write_u16(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, rxctl);
+		mutex_unlock(&ax179_data->rx_ctl_mutex);
+
+		if (ret < 0)
+			return ret;
+	}
+
 	return 0;
 }
 
@@ -852,8 +874,8 @@ static int ax88179a_bind(struct usbnet *dev, struct usb_interface *intf)
 		    ax179_data->fw_version[2], ax179_data->fw_version[3]);
 
 	/* The AX88279 requires both the AX_RX_CTL_IPE and AX_RX_CTL_DROPCRCERR
-	 * bits set in AX_RX_CTL for creating correct RX-URBs. AX_RX_CTL_DROPCRCERR
-	 * is anyway set for all chips, make sure AX_RX_CTL_IPE is set via ip_align.
+	 * bits set in AX_RX_CTL for creating correct RX-URBs. Make sure
+	 * AX_RX_CTL_IPE is set via ip_align.
 	 * Also configure eeprom access parameters.
 	 */
 	if (ax179_data->chip_version == AX_VERSION_AX88279) {
@@ -894,6 +916,9 @@ static int ax88179a_bind(struct usbnet *dev, struct usb_interface *intf)
 	dev->net->vlan_features = NETIF_F_SG | NETIF_F_IP_CSUM |
 				  NETIF_F_IPV6_CSUM | NETIF_F_RXCSUM | NETIF_F_TSO;
 
+	if (ax179_data->chip_version == AX_VERSION_AX88179A)
+		dev->net->hw_features |= NETIF_F_RXFCS | NETIF_F_RXALL;
+
 	netif_set_tso_max_size(dev->net, 16384);
 
 	/* Enable Transmission of Link Speed byte in interrupt URB */
@@ -1039,9 +1064,14 @@ static int ax88179a_rx_fixup(struct usbnet *dev, struct sk_buff *skb)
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
@@ -1050,10 +1080,19 @@ static int ax88179a_rx_fixup(struct usbnet *dev, struct sk_buff *skb)
 		if (pkt_end > hdr_off || (pkt_cnt == 0 && pkt_end != hdr_off))
 			goto err;
 
-		if (pkt_desc & AX179A_RX_PD_DROP || !(pkt_desc & AX179A_RX_PD_RX_OK) ||
-		    pkt_len > (dev->hard_mtu + AX179A_RX_HW_PAD) || pkt_len < 2 + ETH_HLEN) {
+		if (((pkt_desc & AX179A_RX_PD_DROP || !(pkt_desc & AX179A_RX_PD_RX_OK)) &&
+		     !(features & NETIF_F_RXALL)) ||
+		    pkt_len > dev->hard_mtu + AX179A_RX_HW_PAD + fcs_trailer ||
+		    pkt_len < 2 + ETH_HLEN + fcs_trailer) {
 			skb_pull(skb, pkt_len_plus_padd);
 
+			if (pkt_desc & AX179A_RX_PD_DROP)
+				dev->net->stats.rx_dropped++;
+
+			if (!(pkt_desc & AX179A_RX_PD_RX_OK)) {
+				dev->net->stats.rx_crc_errors++;
+				dev->net->stats.rx_errors++;
+			}
 			/* Next RX Packet Descriptor */
 			pkt_desc_ptr++;
 			continue;
@@ -1063,6 +1102,9 @@ static int ax88179a_rx_fixup(struct usbnet *dev, struct sk_buff *skb)
 		if (!ax_skb)
 			goto err;
 
+		if (!(features & NETIF_F_RXFCS))
+			pkt_len -= fcs_trailer;
+
 		skb_put(ax_skb, pkt_len);
 		memcpy(ax_skb->data, skb->data + (ax179_data->ip_align ? AX179A_RX_HW_PAD : 0),
 		       pkt_len);
@@ -1221,6 +1263,9 @@ static int ax88179a_reset(struct usbnet *dev)
 		rxctl |= AX_RX_CTL_IPE;
 	if (dev->net->flags & IFF_PROMISC)
 		rxctl |= AX_RX_CTL_PRO;
+	if (dev->net->features & (NETIF_F_RXFCS | NETIF_F_RXALL) ||
+	    ax179_data->chip_version == AX_VERSION_AX88279)
+		rxctl |= AX_RX_CTL_DROPCRCERR;
 	WRITE_ONCE(ax179_data->rxctl, rxctl);
 	ax88179_write_u16(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, rxctl);
 

-- 
2.47.3

