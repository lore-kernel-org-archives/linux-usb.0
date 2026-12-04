Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.97.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796419324;
	b=N9q1Ap7+CtMlEUG98l6sCNkI5AR8JE5I6Q/6kKKTWV4oBC+WTdpCg2xwiVv20jKnB3BB
	 MlCyi/43FbC2ORXkojBlyfdLZZfRWveH+2Tg+n6/apwNFld2kRzZ2jn4wTWt0/2hXICEZ
	 Mz0WFV//wyQIfvVvCw5eZrESaxYEd7/HJB7xGAkDwl5ok8KTS4/eTSZoouriU2EQu3bKT
	 UXuZ+Kgv5K9dgyDyVdpO6663Sz3DAjK4Er09u8gtIaF6QWwMuHkgo3R6PR67GqRQQ/x7o
	 WlBuuipKx+P8UIW/2TGSxOIRyfMNSBSjeGBGvIhwzJmqcfFjif/cJRjagow+gEpSorQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419324;
	h=DMARC-Filter:DKIM-Signature:Received:X-Spam-Checker-Version:
	 X-Spam-Level:X-Spam-Status:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=3J1qLEnoF3DiyKE5wcaFV0QiFS1mjvlNbt5mIvoHZqY=;
	b=Z09KpuY5G3vJXOwLZoZ3i9e3zqeDz7gcH1Qsh5R193onGcxgPIz/GU9FMNiHIrfgP1ar
	 MSo+7cxK4deZxLGhFRc/ueWG86hFkdsk4sdluLPvVIgC63onta2+yVAMOhK1FeunxrKsK
	 aG0dqbaITERKImGBeHJt1EOwxPYaV7Nnz/D8DRa1vIUXi+uv7wGmhpUBtV1AR4W8zFqZo
	 h2vzWzfSVB82wZ1T24wMaC4kpr3XzQeUQQ1kwcYfQRIsEtVjYoW5s9z7snHy/mFMDVANo
	 Di77+1+hvVTVtYiMnMToTDV91MbUq99kQ5dfwDklm3+HcWpGQZ7KMmFVdDY9cdku0mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=birger-koblitz.de;
	spf=pass smtp.mailfrom=birger-koblitz.de;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=HmpK9yLI;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=x5zud6Gy;
	arc=none smtp.remote-ip=23.88.97.239
Received: from bkemail.birger-koblitz.de (bkemail.birger-koblitz.de [23.88.97.239])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6245B606A330;
	Fri,  4 Dec 2026 21:22:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6245B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=HmpK9yLI;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=x5zud6Gy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1796419322;
	bh=BLNxsLsQ9B6ho8Kd/WP53u/F+68mgwjSXX+06wvxvBk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=HmpK9yLIVKMlSzq2nVLYra/57Td1+I9j8tcUNdoHXcnWNFBDTGUuboG3jVHT/XbCW
	 Y0o8XHBSfUK0grRnjWHWxk00l5G27FYZ9pdB0kDaEksyiREuDiF0g8KnTTW7fAVlMw
	 lD1vK5yIUGKXQxQrhBMumujFRtCR9TkPXfavOJQerk69Hf+Kc3c1U8EN0ez6O11e7N
	 2wxmLtLC5CwoPhyzP2bRS0RB08NnCEJkj6kc+JG8Uf/1MFkYgF/KuBb1Go/+BLsjcT
	 YvwVe5bM3KfBOlLliXeTpJH5gE+KvEYI/np/URNwpvy2hHt/p0jB8d+sjSGPR8/7Eu
	 5bB0f+nZGw73w==
Received: by bkemail.birger-koblitz.de (Postfix, from userid 109)
	id DA6584A2AF; Fri,  4 Dec 2026 21:22:02 +0000 (UTC)
X-Spam-Level: 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1796419321;
	bh=BLNxsLsQ9B6ho8Kd/WP53u/F+68mgwjSXX+06wvxvBk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=x5zud6GyRELyj5eanUA1P6e8pfZZpI2w0A/WbCVck1446HgR78Gb46VliF0McxQdW
	 Dqhhnz3lEUW2C/5R1+ldZ4o7iC7Ga4p1/nmB+2XMF4lHAkaHesp9H5KwTUS0p32D1D
	 03Kg7u1mf/ZcHSNWM0Bcuqsm/o3CxUQX4MzJ1qxlFQfUNpmn/zJfpC21A6hIxls0kl
	 no/B7P8BmDQjdhvzncHKBWHDSRvFwXHtB0GqyD5/y+RQ7FHiLsY6cEKSCnt9wTjg3/
	 TuVaezMQ1/RaggDfzxlaidcwH9HJY3VR6Uskqi20gIBELHTVgsnsU8686clJGQ1y9s
	 1r79QmFhyquXw==
Received: from AMDDesktop.lan (unknown [IPv6:2a00:6020:47a3:e800:271c:c6c5:9fde:77cb])
	by bkemail.birger-koblitz.de (Postfix) with ESMTPSA id 0BAD44A2B1;
	Fri,  4 Dec 2026 21:22:01 +0000 (UTC)
From: Birger Koblitz <mail@birger-koblitz.de>
Date: Fri, 04 Dec 2026 22:21:43 +0100
Subject: [PATCH net-next v4 1/2] net: usb: ax88179: Make receiving FCS on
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
Message-Id: <20261204-fcs-v4-1-32773b612c81@birger-koblitz.de>
References: <20261204-fcs-v4-0-32773b612c81@birger-koblitz.de>
In-Reply-To: <20261204-fcs-v4-0-32773b612c81@birger-koblitz.de>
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

Use read-modify-write for the changes to rxctrl on AX88179A/AX88279.

Fixes: 7d573278f9a5 ("ax88179_178a: Add HW support for AX179A-based chips")
Signed-off-by: Birger Koblitz <mail@birger-koblitz.de>
---
 drivers/net/usb/ax88179_lib.c      | 14 +++++++++++---
 drivers/net/usb/ax88179a_devices.c |  3 +--
 2 files changed, 12 insertions(+), 5 deletions(-)

diff --git a/drivers/net/usb/ax88179_lib.c b/drivers/net/usb/ax88179_lib.c
index 821ee9cd8ded1b8f1e425bcef493fb175ed30376..273c5946e16a159f5f392b822942e0d393d5075f 100644
--- a/drivers/net/usb/ax88179_lib.c
+++ b/drivers/net/usb/ax88179_lib.c
@@ -352,14 +352,22 @@ void ax88179_set_multicast(struct net_device *net)
 	struct usbnet *dev = netdev_priv(net);
 	u8 *m_filter = ((u8 *)dev->data);
 	struct ax88179_data *data;
-	u16 rxctl = 0;
+	u16 rxctl;
 
 	data = dev->driver_priv;
 
-	rxctl = (AX_RX_CTL_START | AX_RX_CTL_AB | AX_RX_CTL_DROPCRCERR);
+	if (data->chip_version >= AX_VERSION_AX88179A) {
+		rxctl = READ_ONCE(data->rxctl);
+		rxctl &= ~(AX_RX_CTL_IPE | AX_RX_CTL_DROPCRCERR | AX_RX_CTL_PRO |
+			AX_RX_CTL_AMALL | AX_RX_CTL_AM);
+	} else {
+		rxctl = (AX_RX_CTL_START | AX_RX_CTL_AB | AX_RX_CTL_DROPCRCERR);
+	}
 	if (data->ip_align)
 		rxctl |= AX_RX_CTL_IPE;
-
+	if (net->features & (NETIF_F_RXFCS | NETIF_F_RXALL) ||
+	    data->chip_version != AX_VERSION_AX88179A)
+		rxctl |= AX_RX_CTL_DROPCRCERR; /* Do not remove FCS from frame */
 	if (net->flags & IFF_PROMISC) {
 		rxctl |= AX_RX_CTL_PRO;
 	} else if (net->flags & IFF_ALLMULTI ||
diff --git a/drivers/net/usb/ax88179a_devices.c b/drivers/net/usb/ax88179a_devices.c
index 69095110e70435806a99274c50d79e86016ec9a0..78a804203202f7741eb62efd10c19253043a3708 100644
--- a/drivers/net/usb/ax88179a_devices.c
+++ b/drivers/net/usb/ax88179a_devices.c
@@ -1216,8 +1216,7 @@ static int ax88179a_reset(struct usbnet *dev)
 	ax88179_write_u8(dev, AX_ACCESS_MAC, AX_TXCOE_CTL, 1, *tmp);
 
 	/* Configure RX control register => start operation */
-	rxctl = AX_RX_CTL_DROPCRCERR | AX_RX_CTL_START | AX_RX_CTL_AP |
-		AX_RX_CTL_AMALL | AX_RX_CTL_AB;
+	rxctl = AX_RX_CTL_START | AX_RX_CTL_AP | AX_RX_CTL_AMALL | AX_RX_CTL_AB;
 	if (ax179_data->ip_align)
 		rxctl |= AX_RX_CTL_IPE;
 	if (dev->net->flags & IFF_PROMISC)

-- 
2.47.3

