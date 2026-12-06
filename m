Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.97.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796558925;
	b=afvbsParWz1LnysN5TR4InOG5IHUb9RAy0kE6ZO1jcfx+IdWn9eJTZ9Tvf/cqJeRBwaD
	 iEBUSU8Qko9Zur5BYG83rCu8dEPY/S2vf7kF7Y512NWj5F9eIlxodIISOLn8zEWyhPewW
	 hhDOswvqwYOUpFCqI/du6qjE6ALodTPbxn8nbpEIoB1mBsLbnYYnUGTQAcfJQYYrivnjZ
	 4MMankqmnffM8/qlFHTcqer5Lme0c4k0kOVbjrEUlYA1fFAQGMdEcS9X3qPZ+Gn3GZXgf
	 2S0dSPW3dqgLGgKO64bT9IvfbUrZbT7uV3AQ8Rn898xZKHASRj+uVokLgEGtPbFNsWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796558925;
	h=DMARC-Filter:DKIM-Signature:Received:X-Spam-Checker-Version:
	 X-Spam-Level:X-Spam-Status:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=EK7HInikJ6HBf5IyXFgums+Rgf7Mwb97rrhrcO7xc9o=;
	b=bCHOpBf55fmME6DwzkwMCf6Vs2RIiVDx4hu1nnD4DcoNHeO3lAwPOa/jGsyCO6Y22tj6
	 aX41tc5ApEAIQ6KIERnVUa5FtBp2K38E+pK5vnoIGlJGFxZrDO83Wtz0LCYpBxr4SZSLV
	 5XwH+aaGydLHlcIE10Vp9Nc0PgSuK4UnZA7K5rJqf8gg/vY8e+EdfrWJqRo1z4us5i/wV
	 Ha+FfgSzosjfuuq9GHjS1EKrwR8zdsbH1/ee6w5CE0wwKv4Raec2fUmDEBU811T9cDqhH
	 cyoA/q6hKNKVtvc8liAtxzS3SJOIE3gUAPMDuKbTbiwm2wMk29INans7ZpS2eIsPVtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=birger-koblitz.de;
	spf=pass smtp.mailfrom=birger-koblitz.de;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=COCwSQJ8;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=QkyOEfMs;
	arc=none smtp.remote-ip=23.88.97.239
Received: from bkemail.birger-koblitz.de (bkemail.birger-koblitz.de [23.88.97.239])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60369606A324;
	Sun,  6 Dec 2026 12:08:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60369606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=COCwSQJ8;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=QkyOEfMs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1796558923;
	bh=4OeJmJAYGo5GW2YNE6sGIlnyuYWSrwn4zGN5+vexslY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=COCwSQJ842Lpnhr0VcVDXLKqEoZskTQDo4w0+yzknFxa4cEUc4gbCa/uUO4mnqYNr
	 e6IeIIpD6tnGQjuXP6PKsWFfh037HhX84bBUr1nz0JhppAi4e5TOuvUo65riBPACMx
	 Hzypn1lAustV+v0KO3iSlgSQMtPTwNDd6rDf1CnT/c8u2aq5fCY3QWHBmrkZ91Jaz3
	 LoXxO9SEcJiJELR/tCEsfZe5cVG6tJ/XzS7FE3KYeIeXK4pzg9bUDT6f0RyivN5Kol
	 GL1j2ppTLS8u4nqOaxv5R7rfTSKtf5fPe8wMcbJ9wSNGhH/hTrnvcfH1Eqydiep2p1
	 B9vhWhoYNQDyw==
Received: by bkemail.birger-koblitz.de (Postfix, from userid 109)
	id EC0B94A2D2; Sun,  6 Dec 2026 12:08:43 +0000 (UTC)
X-Spam-Level: 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1796558922;
	bh=4OeJmJAYGo5GW2YNE6sGIlnyuYWSrwn4zGN5+vexslY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=QkyOEfMslXKE8sl94YHMMj7icz3Jq4CcuREKAnWc9amvv0eGgQaH7bPsPlS6lSkNC
	 Rs0q+0TE+XReECFeXpb1VDeGc/1vwRxiGisbkQifQvvhxm3KLNWqcPVpQnHcyiRlyn
	 HVYskOgqc3/adrUFGTGI3bb6MQCc8eYQPf4GP0nr0+Nqb/GR7MTeGk04DcSQveYjEi
	 vGwZT8WQlJG0tihlYm6BaOd1EwByaD7amuPqqAJp5IfrBAa7oQR1scTEHO8w7hACGZ
	 /lKXAwt4ygNg29KXXxWcWuD8OrURk/jW9ro6h116ccRONH9ejYdf2lxttGexXaIuXN
	 bWvUcXkUOMzHQ==
Received: from AMDDesktop.lan (unknown [IPv6:2a00:6020:47a3:e800:271c:c6c5:9fde:77cb])
	by bkemail.birger-koblitz.de (Postfix) with ESMTPSA id 9F5374A2C4;
	Sun,  6 Dec 2026 12:08:42 +0000 (UTC)
From: Birger Koblitz <mail@birger-koblitz.de>
Date: Sun, 06 Dec 2026 13:07:52 +0100
Subject: [PATCH net-next v5 1/2] net: usb: ax88179: Make receiving FCS on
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
Message-Id: <20261206-fcs-v5-1-b84878a684f2@birger-koblitz.de>
References: <20261206-fcs-v5-0-b84878a684f2@birger-koblitz.de>
In-Reply-To: <20261206-fcs-v5-0-b84878a684f2@birger-koblitz.de>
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
 drivers/net/usb/ax88179_lib.c      | 15 ++++++++++++---
 drivers/net/usb/ax88179a_devices.c |  5 +++--
 2 files changed, 15 insertions(+), 5 deletions(-)

diff --git a/drivers/net/usb/ax88179_lib.c b/drivers/net/usb/ax88179_lib.c
index 821ee9cd8ded1b8f1e425bcef493fb175ed30376..b57d5be56ecec5f818e03c552a29cf815f5079e6 100644
--- a/drivers/net/usb/ax88179_lib.c
+++ b/drivers/net/usb/ax88179_lib.c
@@ -352,14 +352,23 @@ void ax88179_set_multicast(struct net_device *net)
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
-
+	if (net->features & (NETIF_F_RXFCS | NETIF_F_RXALL))
+		rxctl |= AX_RX_CTL_DROPCRCERR; /* Do not remove FCS from frame */
 	if (net->flags & IFF_PROMISC) {
 		rxctl |= AX_RX_CTL_PRO;
 	} else if (net->flags & IFF_ALLMULTI ||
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

