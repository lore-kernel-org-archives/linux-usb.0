Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.97.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716236;
	b=IHF5eewTHzOqr/WA6NOTDSIwTHjuY9zhQ9hJz32Oi8xPI3UfuC6KVMjv20sKN+xM96LU
	 GLuzsgT92G+GHkUiS17tbbkd+3wiJrpXVIapdi7aim2n2cXT1kU2WTXTuAQeMwN3lzFc5
	 0lUwOizN1OX3YpHwEqP3d/2406sy3ko5sRrjRjZ1lJ6hTdE1nzqa0PTaW4Y441SX3/Con
	 4f/Hq0k0SaYklRR+j+shmqcSwbom2l6mVrzyMJWhUGPViCELQ6tpS3Cqg+JYyFKVsVKll
	 GMJ57gkDuUfivAos6JM7erbIvlMauLpGjXFz4aDWv8E0aiYG8HY1bZS68NQ/oP3gecQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716236;
	h=DMARC-Filter:DKIM-Signature:Received:X-Spam-Checker-Version:
	 X-Spam-Level:X-Spam-Status:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=LM1zapkUnoV4j5wEAbXMaDPzADz+tx5Yo1Xbm2YhzXM=;
	b=e4qqmbWfBCdM5mhRgwhiKep1r4S5UKtT5I2hvB0U71YAJuhZ43mf+ojzE4qt7YtUE/CW
	 CFp70lsmOh042nbC+YuUl4CdObuxb8wwapxqZeoiI7pDIrxEnVsaBBZvrBfzFr6TC43Yu
	 bAW2WbshRkzN0qMf/pERMst2iPrTplfLePXsLkj2XKU0jLIIzlrCqT+sO/pqiIL4Yg4xI
	 ha17gFVn+u8GRIjljOsZa/NIqeSpbr30QcKX6NRIdRpripasRaaVCBaZZmLCUsk6330U0
	 3Pb9EWT1wDlpMnLV3nhAyVCkhjDt4n8RW5W8FLdW3NvLg1pOrvsf99Pv8xCvsj+Yo8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=birger-koblitz.de;
	spf=pass smtp.mailfrom=birger-koblitz.de;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b="vRcTm/OQ";
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=e1qx4rYc;
	arc=none smtp.remote-ip=23.88.97.239
Received: from bkemail.birger-koblitz.de (bkemail.birger-koblitz.de [23.88.97.239])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC8A9606A32D;
	Tue,  8 Dec 2026 07:50:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC8A9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=vRcTm/OQ;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=e1qx4rYc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1796716234;
	bh=DzEtPimqfcx8JrlQ2bk+YhhGIXjEJwmYRTCp6ro5R/k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=vRcTm/OQFSLTOt58WPkd4OddLKLyanGB0atboWDVhYq37hb7+YDxYrieD0tda0e75
	 UZEELDbx4ptDSfa9uX5e0O05dqfNmxZ0ZJl8JO1GClJ7WwfkNElyD6eAG349KqWzU6
	 I7HOEql/VGtKnxseM4CPU0eqsZQL+AVXUUT42nWvoZibbKzCPrDILdbyGzKuooIrf+
	 dDKoXFx7MQiM5Rs/mJpa9Ag2tRrL5zNKQJqVvzmztAu34SMr5/PJ+bCzKt3WaQwhd+
	 kt0qR9iNdYq6qxRx5KhEteWNuY/qc6pa9ainjEE8JdJ+Znkhd+cpRwcAGkkeFGXYMV
	 svhPuLersnn7Q==
Received: by bkemail.birger-koblitz.de (Postfix, from userid 109)
	id 935F04A2F1; Tue,  8 Dec 2026 07:50:34 +0000 (UTC)
X-Spam-Level: 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1796716233;
	bh=DzEtPimqfcx8JrlQ2bk+YhhGIXjEJwmYRTCp6ro5R/k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=e1qx4rYcoWg7kC0jx9OsQcZfpIXgHcpTzK53wtcdjXpLsE7WSMzvUw7o2Tp2Xzohe
	 QO8jU/kNl8WylhxreCW7SmsgaYCX2aOAIpKsX/ItUTeKjkhDtuVAgUKcaaFg4Fh1js
	 CRehWPCU1x+QvPuD2PP2ZLewGjzdef791hXJ7VkXePeFdqYDP5f3PsvP0057NZtCCB
	 Vn8CJkhsS/KDh1mAopopgFSKEDbatpMnTH5pBgDXCOL22a1zN6a4+Q4WJCEpAx88CC
	 kubOKdexOVVs1w259lCwG1JpUt2ffTMkNLRoJRDrl/7CuiX+uFx4DRw0wd+m91SjCi
	 sn94ba3UJCArg==
Received: from AMDDesktop.lan (unknown [IPv6:2a00:6020:47a3:e800:271c:c6c5:9fde:77cb])
	by bkemail.birger-koblitz.de (Postfix) with ESMTPSA id 56D7B4A2E3;
	Tue,  8 Dec 2026 07:50:33 +0000 (UTC)
From: Birger Koblitz <mail@birger-koblitz.de>
Date: Tue, 08 Dec 2026 08:49:28 +0100
Subject: [PATCH net-next v6 1/2] net: usb: ax88179: Make
 AX_RX_CTL_DROPCRCERR setting chip dependent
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
Message-Id: <20261208-fcs-v6-1-373023f21361@birger-koblitz.de>
References: <20261208-fcs-v6-0-373023f21361@birger-koblitz.de>
In-Reply-To: <20261208-fcs-v6-0-373023f21361@birger-koblitz.de>
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-usb@vger.kernel.org, 
 Benjamin Larsson <benjamin.larsson@genexis.eu>, 
 Birger Koblitz <mail@birger-koblitz.de>
X-Mailer: b4 0.14.2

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
 drivers/net/usb/ax88179_lib.c      | 12 ++++++++++--
 drivers/net/usb/ax88179a_devices.c |  5 +++--
 2 files changed, 13 insertions(+), 4 deletions(-)

diff --git a/drivers/net/usb/ax88179_lib.c b/drivers/net/usb/ax88179_lib.c
index 821ee9cd8ded1b8f1e425bcef493fb175ed30376..8b9fafb7139a4cdad2a88916dd3452d2971f5585 100644
--- a/drivers/net/usb/ax88179_lib.c
+++ b/drivers/net/usb/ax88179_lib.c
@@ -352,11 +352,19 @@ void ax88179_set_multicast(struct net_device *net)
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
+		if (data->chip_version == AX_VERSION_AX88279)
+			rxctl |= AX_RX_CTL_DROPCRCERR;
+	} else {
+		rxctl = (AX_RX_CTL_START | AX_RX_CTL_AB | AX_RX_CTL_DROPCRCERR);
+	}
 	if (data->ip_align)
 		rxctl |= AX_RX_CTL_IPE;
 
diff --git a/drivers/net/usb/ax88179a_devices.c b/drivers/net/usb/ax88179a_devices.c
index 69095110e70435806a99274c50d79e86016ec9a0..7192674690749bcf2953d774630e8de32ed5c386 100644
--- a/drivers/net/usb/ax88179a_devices.c
+++ b/drivers/net/usb/ax88179a_devices.c
@@ -1216,8 +1216,9 @@ static int ax88179a_reset(struct usbnet *dev)
 	ax88179_write_u8(dev, AX_ACCESS_MAC, AX_TXCOE_CTL, 1, *tmp);
 
 	/* Configure RX control register => start operation */
-	rxctl = AX_RX_CTL_DROPCRCERR | AX_RX_CTL_START | AX_RX_CTL_AP |
-		AX_RX_CTL_AMALL | AX_RX_CTL_AB;
+	rxctl = AX_RX_CTL_START | AX_RX_CTL_AP | AX_RX_CTL_AMALL | AX_RX_CTL_AB;
+	if (ax179_data->chip_version == AX_VERSION_AX88279)
+		rxctl |= AX_RX_CTL_DROPCRCERR;
 	if (ax179_data->ip_align)
 		rxctl |= AX_RX_CTL_IPE;
 	if (dev->net->flags & IFF_PROMISC)

-- 
2.47.3

