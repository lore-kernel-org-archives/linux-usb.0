Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.97.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795944611;
	b=BEeoAdpyGUT+lr77gMzn1hjtPIKIXcGiqIX9x4FJLKaRZHraFTFTaTJqa+j1lnvx3VFV
	 o/wO/gg0vEBxM1TPB5a+m2YdaoZcrOkTDcCzE7Zsb6cUdIeVL6eDzbrLn+dErjPwhhKem
	 ce+fWZ9RmAHrNIgTQjyQydVEfFkzcuNe3oA3s3O/EJ69sUeX5avvIHdXpZpqPS0J1quNr
	 aZCspABPxa/HfKd6OkiV0I6MlvS2t4qmHcAzshIi9E9otGmM5zN/ht3IgYz5IlV8QzeNv
	 W8uoo7UqCtkxGP+93zRBzDBzkmMJ/Dvi4xmBF7ZRPVEK+EujbyBELqPcKfKcVxpjIuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795944611;
	h=DMARC-Filter:DKIM-Signature:Received:X-Spam-Checker-Version:
	 X-Spam-Level:X-Spam-Status:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=nm07Pwu0YLbQiDDu20sodrgQiiFpwIPDO7rBDqhdwRs=;
	b=iY9hmwxe6F6AwsYVuqMt1WCibSTLxRQTs9fXl/Kp/0HFHOVkcDunmtUjKwFRuvQYDJ2l
	 fHfN8bSLcVYDc79AH8oRkdbu4h1pQSUYNfMoQTTk9IwLR1hb3N/BhXEEchoOA2ghKTshW
	 0E8sx2A7h5wXu9PEnpAUNpLvKi6wS74N+eq324N1ZiXVIEmPuCwujohhKSfNXYOCC4g+a
	 gmbNDA2Mf678u6iXvexW4qVPP1E3FDrsyy+ilRZp3Unpk0rSmc6LOcBZewBH6rLu7DODx
	 2PDHog14OsuvSBQf3Mn0RUjMou80yDx2glhw+A28ygWlKDta8wsYmLNEJomvQ817Bsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=birger-koblitz.de;
	spf=pass smtp.mailfrom=birger-koblitz.de;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=mmQO0drd;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=KpHIicGm;
	arc=none smtp.remote-ip=23.88.97.239
Received: from bkemail.birger-koblitz.de (bkemail.birger-koblitz.de [23.88.97.239])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6525B606A329;
	Sun, 29 Nov 2026 09:30:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6525B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=mmQO0drd;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=KpHIicGm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1795944608;
	bh=OBlCDUKJB834GN9kreaR84lCmGtpmGJg7MLqmZC2N78=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=mmQO0drdqXLyK5QjDRSm7NASumXfwBF74229tae+csT9PwMR0hGmAYaGDtSl1UcFp
	 72Yu8aloihZaSf7g+xj2ml65X7784eKCy2WebA0Qc+OsLZelc+m6iCLC4wBpf6Iukd
	 Lur8pvgV7ANCnIbax/iQQcumvZ/0V/LCXaTsvhnFOhXgXci4DBYxX4t//iy/I38fM7
	 d6uMpQs1fQmeQA0TAnGEZuKWec4G2V+MVar2LQQ53RQFLyPYV6CNI+wfehCtt5C0Dm
	 KjwvZLgwGfVjYSFhRNwXNkG0oBtauKLh7QSDfzHTfqUJfRCWsY2X2Njgy3TvzrxjPD
	 ClAzxWa+e40vA==
Received: by bkemail.birger-koblitz.de (Postfix, from userid 109)
	id D2D2449B65; Sun, 29 Nov 2026 09:30:08 +0000 (UTC)
X-Spam-Level: 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1795944604;
	bh=OBlCDUKJB834GN9kreaR84lCmGtpmGJg7MLqmZC2N78=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=KpHIicGmyraRtzglboFgJspDvSIVhaI+KqPZeKbx+oDefXAI3/qKxx6p66BTw4VEj
	 QFXf5O0lFVWgn3WUvlhksJVlyj+EO3h96PR6P+MhJPsJukXghpYel/J5RneeAxzCEU
	 7nUV64n1cU7I/ksjiya8aoTl9AU4J6lyorD/B3RJRAHn5L2gn3EdnNi9N1gCDGxYj9
	 OGl12kWMnEh0aqHuqwhPGwcolXrauTYmqwmJ5q4HzvLczy2bx05TpIAnHQSz6ejGI1
	 oQ06/EGSXrJMWnCmwDMLC3J5cFCUEuwmI3JJ94v/SRpZH09GRPfqXfIW064PvOvmAk
	 h7PpHAJmBec/Q==
Received: from AMDDesktop.lan (unknown [IPv6:2a00:6020:47a3:e800:271c:c6c5:9fde:77cb])
	by bkemail.birger-koblitz.de (Postfix) with ESMTPSA id C8C7E49B58;
	Sun, 29 Nov 2026 09:30:03 +0000 (UTC)
From: Birger Koblitz <mail@birger-koblitz.de>
Date: Sun, 29 Nov 2026 10:29:52 +0100
Subject: [PATCH net-next 3/3] net: usb: ax88179: Enable PTP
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
Message-Id: <20261129-ptp-v1-3-8148c402beaf@birger-koblitz.de>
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

Adds a module parameter ptp_enable which allows to enable PTP
support in the module. The default is not to enable PTP as PTP
is not compatible with segmentation offload on the AX88179A.

Add PTP configuration when the module binds and when the link
comes up. Add ax88179a_get_ts_info() to show PTP support
in ethtool.

Add hooks into the TX and RX path to handle timestamps.

Signed-off-by: Birger Koblitz <mail@birger-koblitz.de>
---
 drivers/net/usb/ax88179a_devices.c | 149 +++++++++++++++++++++++++++++++++++--
 1 file changed, 141 insertions(+), 8 deletions(-)

diff --git a/drivers/net/usb/ax88179a_devices.c b/drivers/net/usb/ax88179a_devices.c
index 69095110e70435806a99274c50d79e86016ec9a0..994e749ffaa2b5e2d7c1e1ec362bd55b9c882a86 100644
--- a/drivers/net/usb/ax88179a_devices.c
+++ b/drivers/net/usb/ax88179a_devices.c
@@ -4,16 +4,21 @@
 #include <linux/phylink.h>
 #include <linux/if_vlan.h>
 #include "ax88179_lib.h"
+#include "ax88179a_ptp.h"
 
 static int ax88179a_reset(struct usbnet *dev);
 
 #define AX88279_EEPROM_LEN			0x4000
 #define AX88179A_EEPROM_LEN			(32 * 20)
 
+static bool ptp_enable;
+module_param(ptp_enable, bool, 0);
+MODULE_PARM_DESC(ptp_enable, "Enable PTP hardware timestamping");
+
 enum ax_bulk_in_speeds {
 	BULK_IN_SPEED_2G5 = 0,
 	BULK_IN_SPEED_1G_SS = 1,
-	BULK_IN_SPEED_1G_HS   = 2,
+	BULK_IN_SPEED_1G_HS = 2,
 	BULK_IN_SPEED_100_FULL_SS = 3,
 	BULK_IN_SPEED_100_HALF_SS = 4,
 	BULK_IN_SPEED_100_FULL_HS = 5,
@@ -137,6 +142,9 @@ static int ax88179a_suspend(struct usb_interface *intf, pm_message_t message)
 	int ret;
 
 	priv = dev->driver_priv;
+	if (netif_running(dev->net))
+		ax88179a_ptp_kill_urbs(dev);
+
 	ax88179_set_pm_mode(dev, true);
 
 	if (netif_running(dev->net)) {
@@ -182,6 +190,7 @@ static int ax88179a_suspend(struct usb_interface *intf, pm_message_t message)
 	}
 
 	ax88179_set_pm_mode(dev, false);
+
 	return 0;
 }
 
@@ -213,7 +222,8 @@ static int ax88179a_resume(struct usb_interface *intf)
 		ax88179_write_cmd(dev, AX88179A_PHY_POWER, 0, 0, 1, &reg8);
 		msleep(250);
 	}
-	ax88179_write_cmd(dev, AX_FW_MODE, AX_FW_MODE_179A, 0, 0, NULL);
+	ax88179_write_cmd(dev, AX_FW_MODE, AX_FW_MODE_179A,
+			  ax179_data->ptp ? AX_USB_EP4_EN : 0, 0, NULL);
 
 	/* Now, that AX_FW_MODE_179A is enabled, the PHY needs a power-cycle.
 	 * PHY-power is re-enabled in ax88179a_reset()
@@ -232,6 +242,11 @@ static int ax88179a_resume(struct usb_interface *intf)
 
 	ax88179_set_pm_mode(dev, false);
 
+	if (netif_running(dev->net) &&
+	    ax179_data->chip_version == AX_VERSION_AX88279 && ax179_data->ptp) {
+		ax179_data->ptp->ptp_read_ts(dev);
+	}
+
 	return usbnet_resume(intf);
 }
 
@@ -353,6 +368,42 @@ static int ax88179a_set_eee(struct net_device *net, struct ethtool_keee *edata)
 	return phylink_ethtool_set_eee(ax179_data->phylink, edata);
 }
 
+static int ax88179a_get_ts_info(struct net_device *net,
+				struct kernel_ethtool_ts_info *info)
+{
+	struct ax88179_data *ax179_data = netdev2data(net);
+
+	if (!ax179_data->ptp)
+		return ethtool_op_get_ts_info(net, info);
+
+	info->so_timestamping = SOF_TIMESTAMPING_TX_SOFTWARE |
+				SOF_TIMESTAMPING_RX_SOFTWARE |
+				SOF_TIMESTAMPING_SOFTWARE |
+				SOF_TIMESTAMPING_TX_HARDWARE |
+				SOF_TIMESTAMPING_RX_HARDWARE |
+				SOF_TIMESTAMPING_RAW_HARDWARE;
+
+	info->phc_index = ax179_data->ptp->phc_index;
+
+	info->tx_types = BIT(HWTSTAMP_TX_OFF) |
+			 BIT(HWTSTAMP_TX_ON) |
+			 BIT(HWTSTAMP_TX_ONESTEP_SYNC) |
+			 BIT(HWTSTAMP_TX_ONESTEP_P2P);
+
+	info->rx_filters = BIT(HWTSTAMP_FILTER_NONE) |
+			   BIT(HWTSTAMP_FILTER_PTP_V1_L4_EVENT) |
+			   BIT(HWTSTAMP_FILTER_PTP_V1_L4_SYNC) |
+			   BIT(HWTSTAMP_FILTER_PTP_V1_L4_DELAY_REQ) |
+			   BIT(HWTSTAMP_FILTER_PTP_V2_L4_EVENT) |
+			   BIT(HWTSTAMP_FILTER_PTP_V2_L4_SYNC) |
+			   BIT(HWTSTAMP_FILTER_PTP_V2_L4_DELAY_REQ) |
+			   BIT(HWTSTAMP_FILTER_PTP_V2_L2_EVENT) |
+			   BIT(HWTSTAMP_FILTER_PTP_V2_L2_SYNC) |
+			   BIT(HWTSTAMP_FILTER_PTP_V2_L2_DELAY_REQ);
+
+	return 0;
+}
+
 static const struct ethtool_ops ax88179a_ethtool_ops = {
 	.get_drvinfo            = ax88179a_get_drvinfo,
 	.get_link		= ethtool_op_get_link,
@@ -370,7 +421,7 @@ static const struct ethtool_ops ax88179a_ethtool_ops = {
 	.set_link_ksettings	= ax88179a_set_link_ksettings,
 	.get_pauseparam		= ax88179a_get_pauseparam,
 	.set_pauseparam		= ax88179a_set_pauseparam,
-	.get_ts_info		= ethtool_op_get_ts_info,
+	.get_ts_info		= ax88179a_get_ts_info,
 };
 
 static int ax88179a_vlan_rx_kill_vid(struct net_device *net, __be16 proto, u16 vid)
@@ -496,7 +547,19 @@ static void ax88179a_mac_config(struct phylink_config *config, unsigned int mode
 static void ax88179a_mac_link_down(struct phylink_config *config,
 				   unsigned int mode, phy_interface_t interface)
 {
-	/* Nothing to do */
+	struct usbnet *dev = netdev_priv(to_net_dev(config->dev));
+	struct ax88179_data *ax179_data = dev->driver_priv;
+
+	if (ax179_data->ptp) {
+		if (ax179_data->chip_version == AX_VERSION_AX88279) {
+			if (ax179_data->ptp->urb)
+				usb_kill_urb(ax179_data->ptp->urb);
+		}
+		if (ax179_data->ptp && ax179_data->chip_version == AX_VERSION_AX88179A)
+			cancel_work_sync(&ax179_data->ptp->req_tx_timestamp);
+
+		ax179_data->ptp->pps_ctrl(dev, false);
+	}
 }
 
 static void ax88179a_mac_link_up(struct phylink_config *config,
@@ -511,6 +574,9 @@ static void ax88179a_mac_link_up(struct phylink_config *config,
 	u8 bulk_config_speed = 0;
 	u16 mode;
 
+	if (ax179_data->ptp)
+		ax179_data->ptp->pps_ctrl(dev, true);
+
 	/* Stop RX/TX for link configuration */
 	ax88179_write_u16(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, AX_RX_CTL_STOP);
 	ax88179_write_u8(dev, AX_ACCESS_MAC, AX88179A_MAC_PATH, 1, 0);
@@ -606,6 +672,11 @@ static void ax88179a_mac_link_up(struct phylink_config *config,
 
 	ax88179_write_u8(dev, AX_ACCESS_MAC, AX88179A_MAC_PATH, 1,
 			 AX_MAC_RX_PATH_READY | AX_MAC_TX_PATH_READY);
+
+	if (ax179_data->ptp) {
+		ax179_data->ptp->ptp_config(dev, speed);
+		ax179_data->ptp->ptp_read_ts(dev);
+	}
 }
 
 static void ax88179a_mac_disable_tx_lpi(struct phylink_config *config)
@@ -797,6 +868,8 @@ static const struct net_device_ops ax88179a_netdev_ops = {
 	.ndo_set_features	= ax88179a_set_features,
 	.ndo_vlan_rx_add_vid	= ax88179a_vlan_rx_add_vid,
 	.ndo_vlan_rx_kill_vid	= ax88179a_vlan_rx_kill_vid,
+	.ndo_hwtstamp_get	= ax88179a_hwtstamp_get,
+	.ndo_hwtstamp_set	= ax88179a_hwtstamp_set,
 };
 
 static int ax88179a_bind(struct usbnet *dev, struct usb_interface *intf)
@@ -896,8 +969,11 @@ static int ax88179a_bind(struct usbnet *dev, struct usb_interface *intf)
 
 	netif_set_tso_max_size(dev->net, 16384);
 
-	/* Enable Transmission of Link Speed byte in interrupt URB */
-	ax88179_write_cmd(dev, AX_FW_MODE, AX_FW_MODE_179A, 0, 0, NULL);
+	/* Enable Transmission of Link Speed byte in interrupt URB
+	 * and optionally PTP functionality
+	 */
+	ax88179_write_cmd(dev, AX_FW_MODE, AX_FW_MODE_179A,
+			  ptp_enable ? AX_USB_EP4_EN : 0, 0, NULL);
 	ax88179_write_cmd(dev, AX_RELOAD_EEPROM_EFUSE, 0, 0, 0, NULL);
 
 	/* Read MAC address from DTB or ASIX chip */
@@ -927,6 +1003,30 @@ static int ax88179a_bind(struct usbnet *dev, struct usb_interface *intf)
 	 */
 	pm_runtime_get_noresume(&intf->dev);
 
+	if (!ptp_enable)
+		return 0;
+
+	ret = ax88179a_ptp_register(dev);
+	if (ret < 0) {
+		netdev_warn(dev->net, "Failed to register PHC device. (%d)\n", ret);
+		netdev_warn(dev->net, "PTP disabled\n");
+		/* Disable PTP functionality again and cycle PHY to take effect */
+		ax88179_write_cmd(dev, AX_FW_MODE, AX_FW_MODE_179A, 0, 0, NULL);
+		ax88179_write_u8(dev, AX88179A_PHY_POWER, 0, 0, 0);
+		msleep(50);
+		return 0;
+	}
+
+	if (ax179_data->ptp && ax179_data->chip_version == AX_VERSION_AX88179A) {
+		ax179_data->ptp->ptp_config(dev, SPEED_UNKNOWN);
+
+		/* Power cycle PHY to make PTP settings take effect,
+		 * reset() will power on the PHY again
+		 */
+		ax88179_write_u8(dev, AX88179A_PHY_POWER, 0, 0, 0);
+		msleep(50);
+	}
+
 	return 0;
 
 initphy_err:
@@ -946,6 +1046,8 @@ static void ax88179a_unbind(struct usbnet *dev, struct usb_interface *intf)
 
 	/* Configure RX control register => stop operation */
 	ax88179_write_u16(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, AX_RX_CTL_STOP);
+	ax88179a_ptp_kill_urbs(dev);
+	ax88179a_ptp_unregister(dev);
 
 	rtnl_lock();
 	phylink_disconnect_phy(ax179_data->phylink);
@@ -1017,8 +1119,10 @@ static int ax88179a_rx_fixup(struct usbnet *dev, struct sk_buff *skb)
 	hdr_off = FIELD_GET(AX179A_RX_DH_DESC_OFFSET, rx_hdr);
 	pkt_cnt = rx_hdr & AX179A_RX_DH_PKT_CNT_MASK;
 
-	/* Consistency check header position */
-	if (hdr_off != skb->len - (pkt_cnt * sizeof(rx_hdr)))
+	/* Consistency check header position, frames with PTP timestamps
+	 * have longer headers than normal frames, so check for minimum size
+	 */
+	if (hdr_off > skb->len - (pkt_cnt * sizeof(rx_hdr)))
 		goto err;
 
 	/* Make sure that the bounds of the metadata array are inside the SKB
@@ -1075,6 +1179,13 @@ static int ax88179a_rx_fixup(struct usbnet *dev, struct sk_buff *skb)
 			__vlan_hwaccel_put_tag(ax_skb, htons(ETH_P_8021Q), vlan_tag);
 		}
 
+		if (pkt_desc & AX179A_RX_PD_PTP) {
+			u64 ts_l = get_unaligned_le64(++pkt_desc_ptr);
+			u64 ts_h = get_unaligned_le64(++pkt_desc_ptr);
+
+			ax88179a_process_rx_ts(ax_skb, ts_l, ts_h);
+		}
+
 		usbnet_skb_return(dev, ax_skb);
 		skb_pull(skb, pkt_len_plus_padd);
 
@@ -1090,6 +1201,7 @@ static int ax88179a_rx_fixup(struct usbnet *dev, struct sk_buff *skb)
 
 static struct sk_buff *ax88179a_tx_fixup(struct usbnet *dev, struct sk_buff *skb, gfp_t flags)
 {
+	struct ax88179_data *ax179_data = dev->driver_priv;
 	u64 tx_desc = skb->len & AX179A_TX_DESC_LEN_MASK;
 	int frame_size = dev->maxpacket;
 	struct sk_buff *ax_skb;
@@ -1132,6 +1244,24 @@ static struct sk_buff *ax88179a_tx_fixup(struct usbnet *dev, struct sk_buff *skb
 	}
 	if (padding_size != 0)
 		skb_put_zero(skb, padding_size);
+
+	if (skb_shinfo(skb)->tx_flags & SKBTX_HW_TSTAMP && ax179_data->ptp) {
+		struct sk_buff *ptp_skb;
+
+		/* Keep the original SKB owned by the socket in our
+		 * queue with PTP SKBs, while continuing TX with a
+		 * clone, so that skb_tstamp_tx() can later return
+		 * the TX timestamp via the socket's error channel.
+		 */
+		skb_shinfo(skb)->tx_flags |= SKBTX_IN_PROGRESS;
+		ptp_skb = skb_clone(skb, GFP_ATOMIC);
+		skb_queue_tail(&ax179_data->ptp->tx_skbs, skb);
+		skb = ptp_skb;
+		// Get the TX timestamp
+		if (ax179_data->chip_version == AX_VERSION_AX88179A)
+			schedule_work(&ax179_data->ptp->req_tx_timestamp);
+	}
+
 	/* Copy TX header */
 	tx_desc_ptr = skb_push(skb, sizeof(tx_desc));
 	put_unaligned_le64(tx_desc, tx_desc_ptr);
@@ -1261,6 +1391,9 @@ static int ax88179a_stop(struct usbnet *dev)
 	struct ax88179_data *ax179_data = dev->driver_priv;
 	u16 reg16 = 0;
 
+	if (ax179_data->ptp && ax179_data->chip_version == AX_VERSION_AX88179A)
+		cancel_work_sync(&ax179_data->ptp->req_tx_timestamp);
+
 	phylink_stop(ax179_data->phylink);
 
 	ax88179_read_cmd(dev, AX_ACCESS_MAC, AX_MEDIUM_STATUS_MODE, 2, 2, &reg16);

-- 
2.47.3

