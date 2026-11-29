Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.97.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795938071;
	b=KrRobYIl12rB0LnlFLPrieW3tO2X+acHYlx1af57fnFzQQue3bzOmWL8x54mQgCll+e7
	 pXfu+0xvg1cYB+6oc/Zp5gTuFQIhtOQwCNiK8FaHvamJL+KBKy/epc1NAnlivEBPr9Jwv
	 g/YgbOT7pgZZcoeub/5c4FLlaiF5UxZ82FBNJ2O9IIsM1s9LRCCxdleE3rSqPbljnMufo
	 +I2ljBFvERi2TlnJpjFVTq/LWpAl7XDROIvTEcI5hukoYQNelzjcvz0dNWkT9LfCPh6/R
	 bO9FRpQgSDYRtbqgXdDc3t1daavU0SH+sCoMMUF81w9YLe82OIDJJlSn3dJ/zRfnzZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795938071;
	h=DMARC-Filter:DKIM-Signature:Received:X-Spam-Checker-Version:
	 X-Spam-Level:X-Spam-Status:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=RIvv9Xo8rhqLffDoly73WbFLdKewAtB9oIEBfJDTTGQ=;
	b=djGyFIqSljeY+2WBFazhUMmM1T2NXcbtZWRZ1NsFP57yuJ9EVmIQqZlwMkl+cWm8lfML
	 P/f67nrXMESGBCN4fYadnbGu0iqni6xL+2NCqfaQbKV6TWLAVt8e9faiBFKjKodLaTCEp
	 otYzvCebynJlRqf5osZnop79AM3sFAILh3SykqMnaLtLXbRuPyFzIC2XEl4TfeRLe85c8
	 2mh3i+sRCRUTAd2OYUBLBw2KIrMobufBldqn7ALU/hMLbBH1LTgxTNF71jZAroXEs5krY
	 Rkus65vmAapyeIf4Bow4bY2exTZT4GQQ3N43LZrys8UPF6UlJlqDeO9zE/mIJg48b6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=birger-koblitz.de;
	spf=pass smtp.mailfrom=birger-koblitz.de;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=o8+YsdNP;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=EkboYgqu;
	arc=none smtp.remote-ip=23.88.97.239
Received: from bkemail.birger-koblitz.de (bkemail.birger-koblitz.de [23.88.97.239])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72D09606A326;
	Sun, 29 Nov 2026 07:41:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72D09606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=o8+YsdNP;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=EkboYgqu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1795938069;
	bh=h+455+pcqQdbd2MpBD7PfPSgq7KdQcUEyoiiXcKiKjY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=o8+YsdNPerhjt/cKYrlJK+awXEArkoMTkxyfZSRAzTaXYe4Zsn4yDaoev57lOr9v7
	 1XboZMCdM2NjuklvHumdHt1mQxtFrGlcBt4anE6nNUnEwPSDRVTFLCrhff+m002zfi
	 5Exr8L/xZ4IPHCssQUESS5q5ELBhjCVMGiXn9wfT5lZvEIFD43nKH7HGFCzS/YAneS
	 bZfSN8jk7jaJ+gF2qfPU2m1F1ARHwWY1VFxjvI8I93tSs6Vz7c1k2rcLzWOeAWUgy4
	 FfbAIzLW7QHkDoBlU4+ThO0ItbwESqR9AurH7eZkViZ8LtgXyFP8AyRJyo/Ab1BE3c
	 SOp2tLf7YwcIg==
Received: by bkemail.birger-koblitz.de (Postfix, from userid 109)
	id 08D0849B61; Sun, 29 Nov 2026 07:41:09 +0000 (UTC)
X-Spam-Level: 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1795938066;
	bh=h+455+pcqQdbd2MpBD7PfPSgq7KdQcUEyoiiXcKiKjY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=EkboYgqutTURHWX0d1g7EJ++nZf4J0uoiVnTh1YEq7z1cxbW8fVRB5UwlTh2X3CNc
	 vtrdUOoUBlkjo5zoYvpclYoxPOG89vz5e13Ru+oCmOQkSWs0s4rk/X76eiwmR/WcZA
	 o/Tu0FRVwxYto4v2kGyxzKDHXQzxcFkBGZCxV/cdj0S/g+B+zb1a2Nqdl7E05ROMfa
	 F390SSLyG+SCG3RpN8kWTFdDjxrQ0GmSvwJ6DRGbfsTmjVMbBa5OKxE9H9rMv9gKsX
	 vVkPziO00x9s1G0TKCRqYwjTASAvXMDqfC20MYWkqDJBJbvWe2KjmMFeg24EjYP1OW
	 YOD8fHWhIu1gg==
Received: from AMDDesktop.lan (unknown [IPv6:2a00:6020:47a3:e800:271c:c6c5:9fde:77cb])
	by bkemail.birger-koblitz.de (Postfix) with ESMTPSA id 57B3F49B52;
	Sun, 29 Nov 2026 07:41:06 +0000 (UTC)
From: Birger Koblitz <mail@birger-koblitz.de>
Date: Sun, 29 Nov 2026 08:40:57 +0100
Subject: [PATCH net-next v2 1/2] net: usb: ax88179: Make receiving FCS on
 AX88179A configurable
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
Message-Id: <20261129-fcs-v2-1-f60d6b105a15@birger-koblitz.de>
References: <20261129-fcs-v2-0-f60d6b105a15@birger-koblitz.de>
In-Reply-To: <20261129-fcs-v2-0-f60d6b105a15@birger-koblitz.de>
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-usb@vger.kernel.org, 
 Benjamin Larsson <benjamin.larsson@genexis.eu>, 
 Birger Koblitz <mail@birger-koblitz.de>
X-Mailer: b4 0.14.2

Make reception of FCS on AX88179A configuration-dependent.

In contrast to what the name suggests, AX_RX_CTL_DROPCRCERR
actually instructs the MAC to leave the FCS attached to the end of the
Ethernet frame when sent by the USB-adapter to the host. This was
tested for AX88179A as well as on the AX88772D, which behaves the same
as the AX88179A in respect of this flag, as this refers to MAC
functionality and the AX88772D is merely a AX88179A with a different
integrated 100Mbit PHY.
For the older AX88179, the behaviour does not change.

For AX88279-based adapters, the flag must be set in order to receive
complete frames, however, the FCS is not necessarily usable, as it
is only part of the transferred up-to 8-byte padding area, and for
some frame-lengths only 2 of the 4 bytes of the FCS are transferred
to the host.

The AX_RX_CTL_DROPCRCERR flag has no influence on dropping of corrupt
frames already by the USB adapter.

Fixes: 7d573278f9a5 ("ax88179_178a: Add HW support for AX179A-based chips")
Signed-off-by: Birger Koblitz <mail@birger-koblitz.de>
---
 drivers/net/usb/ax88179_lib.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/net/usb/ax88179_lib.c b/drivers/net/usb/ax88179_lib.c
index 821ee9cd8ded1b8f1e425bcef493fb175ed30376..6a0023e6153dc9286b49c3c6b5fe41532faa7a53 100644
--- a/drivers/net/usb/ax88179_lib.c
+++ b/drivers/net/usb/ax88179_lib.c
@@ -352,14 +352,19 @@ void ax88179_set_multicast(struct net_device *net)
 	struct usbnet *dev = netdev_priv(net);
 	u8 *m_filter = ((u8 *)dev->data);
 	struct ax88179_data *data;
-	u16 rxctl = 0;
+	u16 rxctl;
 
 	data = dev->driver_priv;
 
-	rxctl = (AX_RX_CTL_START | AX_RX_CTL_AB | AX_RX_CTL_DROPCRCERR);
+	rxctl = READ_ONCE(data->rxctl);
+	rxctl &= ~(AX_RX_CTL_IPE | AX_RX_CTL_DROPCRCERR | AX_RX_CTL_PRO |
+		   AX_RX_CTL_AMALL | AX_RX_CTL_AM);
+
 	if (data->ip_align)
 		rxctl |= AX_RX_CTL_IPE;
-
+	if (net->features & (NETIF_F_RXFCS | NETIF_F_RXALL) ||
+	    data->chip_version != AX_VERSION_AX88179A)
+		rxctl |= AX_RX_CTL_DROPCRCERR;
 	if (net->flags & IFF_PROMISC) {
 		rxctl |= AX_RX_CTL_PRO;
 	} else if (net->flags & IFF_ALLMULTI ||

-- 
2.47.3

