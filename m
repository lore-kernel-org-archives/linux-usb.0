Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.97.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145457;
	b=zUHje1bgVbT7a7mV8SGbtAxWQQN8bcGHXNwm34HrGI3rfpgJJO8B3vs5Qe+YFtPLIfFo
	 OYgDZ6yAlMeIbWBAerLylgeTsQ45Ylz6MekV9zL1VOZ0g6GGIbZATV/uFcbLFV1ZEOE57
	 IqPtszn9zGfKxVcoz+42BBopWogmEBQXGRsAyP+sYpMhl8tvTCS1XGKDk0bju1TLgfdxO
	 xutqQ4zKVUhT6qhBwUkQ5xrJiFAFEMfyWL5kQsZ45g5RQ/lgf/Id4MFSTtaqLLkZgRtHv
	 2EsTGwTb+4RowzTsJtrP54HJY+ZbdTrEIAISPNKlgFJ8bE3RYiutokUOEG6AKwv5DMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145457;
	h=DMARC-Filter:DKIM-Signature:Received:X-Spam-Checker-Version:
	 X-Spam-Level:X-Spam-Status:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=uao3PTONP140ko1YHvzaBkFQkUYynJ6Jl8ueNkE7UxQ=;
	b=UKEk6/wZL6wMELvW2AP6EXES9t/Mljcqfl2lKiodrqa9Nf4Gi0GIhuS3xCTzEuXVhZtO
	 ykmt1GmC+PMMai7p5sPiY9PP4aS0CugEqoh6zDvUgZ74dbf5TUjvOe2KwDdPu8IfRm6jV
	 AohFtF4ri52P9OpIufdwiR/tfPs4MAaP6QjF08XYf3WRR3Hi+mQQP3N/7oxer+neIt/2A
	 aJaF/SxJzsQCoyp7BgS9kjPOkxarceMsNurGTjimXaXIkPmqhQsiWxxeifjjlx7O961tq
	 oumoI8vkn4PdpDI94VVJo7UYP8VnKxOx8WFwxhrFQM/RbYDySGbOrP6LKPxd1MrBRpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=birger-koblitz.de;
	spf=pass smtp.mailfrom=birger-koblitz.de;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=ZHzwrd9w;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=HbBALe9M;
	arc=none smtp.remote-ip=23.88.97.239
Received: from bkemail.birger-koblitz.de (bkemail.birger-koblitz.de [23.88.97.239])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D61C606A322;
	Tue,  1 Dec 2026 17:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D61C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=ZHzwrd9w;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=HbBALe9M
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1796145455;
	bh=OEjeOUmQa73pMi+E4UuF+XYmefmY6tW7DZBWtEoaLac=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=ZHzwrd9wJw79+WW3vh2xYK7zn/VcsGNK8Xc+TtUCoeqR9a8t7jZoBuj6Ua+XPMjmc
	 jRuNZPTmS0mWDwEMBQU4oGP8hL08N9wSWFoyuMGDPwp1BCr35rtFmcGMMxK+5TRhgZ
	 dTbCRoUci8jqOsh0+GELj4tLazpew0VmHVCj3FFJNDo9WirE2/YdI1CxNsopTV8MPY
	 IMMKINkED1tw+6qjD2DHOaJPCAv1sftN+zX4Ph1NX+FodsX3wS0G0IpszaH0umE4wH
	 RZkOX/8Rn7DbZS4oS1Ba42M67TL7RGUOoI+zZ1xllHIi2A5G5hmnakkVM5EA/9ZJVf
	 Yjbj4R6Y461lA==
Received: by bkemail.birger-koblitz.de (Postfix, from userid 109)
	id C3C5D4A26E; Tue,  1 Dec 2026 17:17:35 +0000 (UTC)
X-Spam-Level: 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1796145454;
	bh=OEjeOUmQa73pMi+E4UuF+XYmefmY6tW7DZBWtEoaLac=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=HbBALe9MeG7ptZzL3rATzStiKEjbD2HK7sRlH/t1az2rMxm4GC11Zcb1Haw8f+s+k
	 FKpZj0A7zqkg5qLTbyDXkRNt3wCgdvzm09z9FpdQz0BPN0fLGZXgqy9wb/tJZfthrJ
	 bUCh5R9/5CBHZ7yZYaEwT5zHrvlHhi7b8X5WQsfvEYf54yYM0fsQVmcvTkudMF+UMi
	 Pr0LAJf6zrWvvxaS8J4IzsQYiwk4suYFPbLsM7jCXmq9jDAKAdNjmhuAKzo8uKPH2S
	 mjL1ZKqtjBpR2ZfwCZb2SCWE4AwyQonQ1mIEaXmFfi0U/MoLA/imwb+2d6TPzQRZN1
	 nDiqGcl7k+4oQ==
Received: from AMDDesktop.lan (unknown [IPv6:2a00:6020:47a3:e800:271c:c6c5:9fde:77cb])
	by bkemail.birger-koblitz.de (Postfix) with ESMTPSA id 435A04A25F;
	Tue,  1 Dec 2026 17:17:34 +0000 (UTC)
From: Birger Koblitz <mail@birger-koblitz.de>
Date: Tue, 01 Dec 2026 18:17:30 +0100
Subject: [PATCH net-next v3 2/2] net: usb: ax88179: Support NETIF_F_RXFCS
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
Message-Id: <20261201-fcs-v3-2-6c355917b17e@birger-koblitz.de>
References: <20261201-fcs-v3-0-6c355917b17e@birger-koblitz.de>
In-Reply-To: <20261201-fcs-v3-0-6c355917b17e@birger-koblitz.de>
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
 drivers/net/usb/ax88179a_devices.c | 52 +++++++++++++++++++++++++++++++++-----
 1 file changed, 46 insertions(+), 6 deletions(-)

diff --git a/drivers/net/usb/ax88179a_devices.c b/drivers/net/usb/ax88179a_devices.c
index 69095110e70435806a99274c50d79e86016ec9a0..04d8f37bc7ebef3f2e530cb41f403dca9d0dd7d7 100644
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
@@ -780,6 +782,20 @@ static int ax88179a_set_features(struct net_device *net, netdev_features_t featu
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
+		ret = ax88179_write_u16(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, rxctl);
+		if (ret < 0)
+			return ret;
+	}
+
 	return 0;
 }
 
@@ -852,8 +868,8 @@ static int ax88179a_bind(struct usbnet *dev, struct usb_interface *intf)
 		    ax179_data->fw_version[2], ax179_data->fw_version[3]);
 
 	/* The AX88279 requires both the AX_RX_CTL_IPE and AX_RX_CTL_DROPCRCERR
-	 * bits set in AX_RX_CTL for creating correct RX-URBs. AX_RX_CTL_DROPCRCERR
-	 * is anyway set for all chips, make sure AX_RX_CTL_IPE is set via ip_align.
+	 * bits set in AX_RX_CTL for creating correct RX-URBs. Make sure
+	 * AX_RX_CTL_IPE is set via ip_align.
 	 * Also configure eeprom access parameters.
 	 */
 	if (ax179_data->chip_version == AX_VERSION_AX88279) {
@@ -894,6 +910,11 @@ static int ax88179a_bind(struct usbnet *dev, struct usb_interface *intf)
 	dev->net->vlan_features = NETIF_F_SG | NETIF_F_IP_CSUM |
 				  NETIF_F_IPV6_CSUM | NETIF_F_RXCSUM | NETIF_F_TSO;
 
+	if (ax179_data->chip_version == AX_VERSION_AX88179A) {
+		dev->net->hw_features |= NETIF_F_RXFCS | NETIF_F_RXALL;
+		dev->net->vlan_features |= NETIF_F_RXFCS | NETIF_F_RXALL;
+	}
+
 	netif_set_tso_max_size(dev->net, 16384);
 
 	/* Enable Transmission of Link Speed byte in interrupt URB */
@@ -1039,9 +1060,14 @@ static int ax88179a_rx_fixup(struct usbnet *dev, struct sk_buff *skb)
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
@@ -1050,10 +1076,19 @@ static int ax88179a_rx_fixup(struct usbnet *dev, struct sk_buff *skb)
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
@@ -1063,6 +1098,9 @@ static int ax88179a_rx_fixup(struct usbnet *dev, struct sk_buff *skb)
 		if (!ax_skb)
 			goto err;
 
+		if (!(features & NETIF_F_RXFCS))
+			pkt_len -= fcs_trailer;
+
 		skb_put(ax_skb, pkt_len);
 		memcpy(ax_skb->data, skb->data + (ax179_data->ip_align ? AX179A_RX_HW_PAD : 0),
 		       pkt_len);
@@ -1216,12 +1254,14 @@ static int ax88179a_reset(struct usbnet *dev)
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

