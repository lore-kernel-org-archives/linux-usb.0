Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.97.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795938071;
	b=fatkCEnWvkAyq2v1i8crKDGXd4FyvqVCezHjD8FOyhqVBrk5EPPTzaFjJlMrC2DnvED8
	 xSMU47ajlwi8J0K4sni0mNa2s/Pi5nFw0+y3EkI6SvxX661YamLz7PfEq/6fLGMbXLAL2
	 Nt6Y4iuQdpAce+JSoLoAr1jCdlDNsXtDGtA1OHKJq++EPkgh8yxrhH4f2QG19xvpJDie5
	 6E/ZCYW1JIwG2+KYFEtOQ/rK3ncbTKZgSYVcLRHytMO37H/ZQH3GLD5+LwxMbUhvv058l
	 prAXg/zlS3mhxSvHaq/6Tsl19dpDQMRwyVjoi3y6qoepxE4B1IBGllk1blGOAJOL0nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795938071;
	h=DMARC-Filter:DKIM-Signature:Received:X-Spam-Checker-Version:
	 X-Spam-Level:X-Spam-Status:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=mE5w0LecptpqvR8cU3xiNtk0eUX08REsG4oZN2t1MyQ=;
	b=vKNoL7qcArmQpjNNkWf+oNAbQvGY8WRqLn4GKUNfQjL37YSDkfdDgFf+ctvcx8WhDHIr
	 2NINL7MoIZOhq6glI3DcwAwOmajM8d9m/Jbm1PBFY1a7w870WXQCIY+082olVLFDMmMmu
	 1NkgX69IsZwUZEJEaIf4omIbzKfQLkjcjuSgDOjFI9DkOMxj+ueoh+LJ5LTP/8hmLvhNU
	 BcrY5FwIko3rxdgtv9p42tYphC3K9qvfpDkw+8v/2xIkGRCBDsOOjKLdDx/zpbrchJ0vV
	 HuSN74FfSSjfKKFTW80ejAZBrVJDAJ24HNJZQwEXzSgld4vqlSUMZ1BAlaO+B93k/WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=birger-koblitz.de;
	spf=pass smtp.mailfrom=birger-koblitz.de;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=RayBBWjF;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=g+rA4ce7;
	arc=none smtp.remote-ip=23.88.97.239
Received: from bkemail.birger-koblitz.de (bkemail.birger-koblitz.de [23.88.97.239])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2491B606A33A;
	Sun, 29 Nov 2026 07:41:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2491B606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=RayBBWjF;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=g+rA4ce7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1795938069;
	bh=ISxzDHdEJEpDht9Zogh5GarO5KSM5sirtb/MObK6im0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=RayBBWjFcwFdzAgIG7z13dVhlL0R3pgy1CoG2AR6Rb0/lPaBWOTsRH2shmHuQyPNB
	 wFHvquLCP7H7EXr78nMPqqWgBX43TU79n60jRqszWgx/WJDT1pZJ/aF9GozjjJEWM2
	 gtvpQOolfsmb5SwkAwsKAdTDv/cQmNChtwdbuhvaMnzvyxrJ5A1Pg7s+hsQdHDJNlr
	 vP119wXjLbPBqxqlgd3Ku983RsECWwPZe21jJnUW9SkKMPofblK6zhAgwEdXeoXKp3
	 541X5gQlxpOxXNzs/iw5hDjwGE+yMumjAenJ/y47aFKtBmMYexvMvO0427abvHOJxG
	 Jts0sJumi+vVg==
Received: by bkemail.birger-koblitz.de (Postfix, from userid 109)
	id 9D27349B64; Sun, 29 Nov 2026 07:41:09 +0000 (UTC)
X-Spam-Level: 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1795938066;
	bh=ISxzDHdEJEpDht9Zogh5GarO5KSM5sirtb/MObK6im0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=g+rA4ce7G8cuBXCAt63vQgCnxA2NdE/kP7HCaQtqxe0csTCm2TzvmSwcDilKcai8/
	 4ay8Ln2pFgieUlPtcS5qgErHVRToWkaBy8fibgA8UJVvdOFKSRmUnY5GDUlbPOg0aa
	 31HYxW+d8vhDm4rScAWGBPbMvk9yOpn5lbeiZmzxaKWc1ii5DSxFV23sttaeBtR/9O
	 rzII/xJ7aEL0vZopM5nDkwSZttdwWb7Rnvu9/vdwPiRpNC7oPZ8K7oVUceOXL4aJuo
	 vYwMZ4ISy/xb+6tP8TyuOgt7H+ySRMaoGkfU9RIaW4dZ0l+ivSq9k6ScUQwYwh+bP4
	 ZfKCvoeItHMJg==
Received: from AMDDesktop.lan (unknown [IPv6:2a00:6020:47a3:e800:271c:c6c5:9fde:77cb])
	by bkemail.birger-koblitz.de (Postfix) with ESMTPSA id 9523949B55;
	Sun, 29 Nov 2026 07:41:06 +0000 (UTC)
From: Birger Koblitz <mail@birger-koblitz.de>
Date: Sun, 29 Nov 2026 08:40:58 +0100
Subject: [PATCH net-next v2 2/2] net: usb: ax88179: Support NETIF_F_RXFCS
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
Message-Id: <20261129-fcs-v2-2-f60d6b105a15@birger-koblitz.de>
References: <20261129-fcs-v2-0-f60d6b105a15@birger-koblitz.de>
In-Reply-To: <20261129-fcs-v2-0-f60d6b105a15@birger-koblitz.de>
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

Suggested-by: Benjamin Larsson <benjamin.larsson@genexis.eu>
Signed-off-by: Birger Koblitz <mail@birger-koblitz.de>
---
 drivers/net/usb/ax88179a_devices.c | 50 +++++++++++++++++++++++++++++++++-----
 1 file changed, 44 insertions(+), 6 deletions(-)

diff --git a/drivers/net/usb/ax88179a_devices.c b/drivers/net/usb/ax88179a_devices.c
index 69095110e70435806a99274c50d79e86016ec9a0..21cf90d69f502ec2c5473b7fc1565290851bfeaf 100644
--- a/drivers/net/usb/ax88179a_devices.c
+++ b/drivers/net/usb/ax88179a_devices.c
@@ -717,10 +717,12 @@ static int ax88179a_mii_ioctl(struct net_device *net, struct ifreq *rq, int cmd)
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
@@ -780,6 +782,18 @@ static int ax88179a_set_features(struct net_device *net, netdev_features_t featu
 		if (ret < 0)
 			return ret;
 	}
+
+	if (changed & (NETIF_F_RXFCS | NETIF_F_RXALL)) {
+		u16 rxctl = READ_ONCE(ax179_data->rxctl);
+
+		if (features & (NETIF_F_RXFCS | NETIF_F_RXALL))
+			rxctl |= AX_RX_CTL_DROPCRCERR;
+		else
+			rxctl &= ~AX_RX_CTL_DROPCRCERR;
+		WRITE_ONCE(ax179_data->rxctl, rxctl);
+		ax88179_write_u16(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, rxctl);
+	}
+
 	return 0;
 }
 
@@ -852,8 +866,8 @@ static int ax88179a_bind(struct usbnet *dev, struct usb_interface *intf)
 		    ax179_data->fw_version[2], ax179_data->fw_version[3]);
 
 	/* The AX88279 requires both the AX_RX_CTL_IPE and AX_RX_CTL_DROPCRCERR
-	 * bits set in AX_RX_CTL for creating correct RX-URBs. AX_RX_CTL_DROPCRCERR
-	 * is anyway set for all chips, make sure AX_RX_CTL_IPE is set via ip_align.
+	 * bits set in AX_RX_CTL for creating correct RX-URBs. Make sure
+	 * AX_RX_CTL_IPE is set via ip_align.
 	 * Also configure eeprom access parameters.
 	 */
 	if (ax179_data->chip_version == AX_VERSION_AX88279) {
@@ -894,6 +908,11 @@ static int ax88179a_bind(struct usbnet *dev, struct usb_interface *intf)
 	dev->net->vlan_features = NETIF_F_SG | NETIF_F_IP_CSUM |
 				  NETIF_F_IPV6_CSUM | NETIF_F_RXCSUM | NETIF_F_TSO;
 
+	if (ax179_data->chip_version == AX_VERSION_AX88179A) {
+		dev->net->hw_features |= NETIF_F_RXFCS | NETIF_F_RXALL;
+		dev->net->vlan_features |= NETIF_F_RXFCS | NETIF_F_RXALL;
+	}
+
 	netif_set_tso_max_size(dev->net, 16384);
 
 	/* Enable Transmission of Link Speed byte in interrupt URB */
@@ -1039,9 +1058,14 @@ static int ax88179a_rx_fixup(struct usbnet *dev, struct sk_buff *skb)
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
@@ -1050,10 +1074,19 @@ static int ax88179a_rx_fixup(struct usbnet *dev, struct sk_buff *skb)
 		if (pkt_end > hdr_off || (pkt_cnt == 0 && pkt_end != hdr_off))
 			goto err;
 
-		if (pkt_desc & AX179A_RX_PD_DROP || !(pkt_desc & AX179A_RX_PD_RX_OK) ||
-		    pkt_len > (dev->hard_mtu + AX179A_RX_HW_PAD) || pkt_len < 2 + ETH_HLEN) {
+		if (((pkt_desc & AX179A_RX_PD_DROP || !(pkt_desc & AX179A_RX_PD_RX_OK)) &&
+		     !(features & NETIF_F_RXALL)) ||
+		    pkt_len > dev->hard_mtu + AX179A_RX_HW_PAD + fcs_trailer ||
+		    pkt_len < 2 + ETH_HLEN) {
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
@@ -1063,6 +1096,9 @@ static int ax88179a_rx_fixup(struct usbnet *dev, struct sk_buff *skb)
 		if (!ax_skb)
 			goto err;
 
+		if (!(features & NETIF_F_RXFCS))
+			pkt_len -= fcs_trailer;
+
 		skb_put(ax_skb, pkt_len);
 		memcpy(ax_skb->data, skb->data + (ax179_data->ip_align ? AX179A_RX_HW_PAD : 0),
 		       pkt_len);
@@ -1216,12 +1252,14 @@ static int ax88179a_reset(struct usbnet *dev)
 	ax88179_write_u8(dev, AX_ACCESS_MAC, AX_TXCOE_CTL, 1, *tmp);
 
 	/* Configure RX control register => start operation */
-	rxctl = AX_RX_CTL_DROPCRCERR | AX_RX_CTL_START | AX_RX_CTL_AP |
-		AX_RX_CTL_AMALL | AX_RX_CTL_AB;
+	rxctl = AX_RX_CTL_START | AX_RX_CTL_AP | AX_RX_CTL_AMALL | AX_RX_CTL_AB;
 	if (ax179_data->ip_align)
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

