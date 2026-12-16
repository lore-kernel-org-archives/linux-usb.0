Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.97.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398177;
	b=qDiMcj3rlaMKHZlVUuwDSvHJ4gkacdTSz9TXVRisSnj2gIeyVK7aPaHXYIogShbJ3TKR
	 4mOI2mKjsWuXBuOFBDe66tuubRZYK7Y350j8+EWQ1/GyUK60KW/xQxIeuwKXzLF0CvbA1
	 Fs5Elht8qtGTI9zwY3XijvV9MONHp1pPcWHlvIFALW83VV/7xAWGZr/T2fiaiRvY6QsE1
	 v55WwudDL3kmPgUipMadjUS3fhU+YRW8R0mtcs2e1CBF/yfVfZ7TH566HDZR6OK3iwwRE
	 UJaKWE6+2FmCfjTG5il0v8OHvYcOODM7dL6su/c6rFpWeUpFOFYGld2/AQltTXYEMNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398177;
	h=DMARC-Filter:DKIM-Signature:Received:X-Spam-Checker-Version:
	 X-Spam-Level:X-Spam-Status:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=LM1zapkUnoV4j5wEAbXMaDPzADz+tx5Yo1Xbm2YhzXM=;
	b=CGrE4WBoQvDKSa7iJZxNLtawShwiOiBmEJus2fRnL4jliNRHvX6Rr+BL7Uq73ALWxamE
	 XlEjl7+Ei+7o+ez+cSqQECq8vljto3Z7OE4vByrcYqoeCgQvkC0mG5C9kteKBN5d0Zo4D
	 xvNak1t6p7AtsxDZHULT53QWT6oKE7n2qKMlUjoIm5otUmZF/Gj7gPxy4QBXPt3SoqEyM
	 HphftMnWTK6Ie52xul0kNa8db/v2q/wbACJQwfQN6sNDA7ciJopas6nqIDbfvNmvhKcVE
	 KhZBSbYFx7kzeftrTGmUbj4ngEdgO113cOMds8pqElVjJqOgNFH4abYHxhaaDJw1c7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=birger-koblitz.de;
	spf=pass smtp.mailfrom=birger-koblitz.de;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=FdDXxxAv;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=rKzlAkyM;
	arc=none smtp.remote-ip=23.88.97.239
Received: from bkemail.birger-koblitz.de (bkemail.birger-koblitz.de [23.88.97.239])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F101606A31F;
	Wed, 16 Dec 2026 05:16:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F101606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=FdDXxxAv;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=rKzlAkyM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1797398175;
	bh=DzEtPimqfcx8JrlQ2bk+YhhGIXjEJwmYRTCp6ro5R/k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=FdDXxxAvKv03RFy+J5TUCGf/VPvWUohROYUJgin+GEPUaTvB5yt3eIKD+7EZ0gV3+
	 h7ZuKavZXceDTjhPe6u8AjeyeR3FB5B9shXsfv+SMQPs29DJH1m8hJMfkC1rE6o2Uj
	 9OEcoBvn3pgNkzhFERSbhNUTE4UTDI3vhSAQ+3RO064Jeq7D0Czmv635eXvP5Rv5lh
	 iIKosEAH7Apngz4p2KToDXZe+YZoa4xLEWFP+s5+l2H1fOWsLnSJjK/AsqVxntayTl
	 u5nWXZQXxi9lrAePod3lHJciQjUZSo3aKqPXnuYpa17oOemkujxFzqHCs+SOQInxTi
	 3tGdzZI4GYV9A==
Received: by bkemail.birger-koblitz.de (Postfix, from userid 109)
	id 9809A4A1B1; Wed, 16 Dec 2026 05:16:15 +0000 (UTC)
X-Spam-Level: 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1797398174;
	bh=DzEtPimqfcx8JrlQ2bk+YhhGIXjEJwmYRTCp6ro5R/k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=rKzlAkyMy92be+SAb4IQc/OF19vn88FTglQavsldyZ8RCm2D4TTgOUxkQBVPqDOwi
	 Fk3c0/cmkY3TaCmlscH21T9eUZSXba3JBS9gx+XMlEcuTuOwJtEZAAZ4Fj+3Xqqk4c
	 gZudk6GUVj4IjkvGLhEr4o36jw3jPu/lbNPYLDTq/4KQmWkYIfBr1B/PK+MgkIG94i
	 iQFTld5s+IkSeBdgAx6/f1GIJv4h6nCx3jL76dNS3tMl3bXWqKQPWaXIV4qcfTtYgl
	 1EWRJtEANR5rTjY62r72wUqhF79o5Y55juWBdHKhAs5tKWcmkneAvpARgMJuYrNBvq
	 C+JoXOu72sglg==
Received: from AMDDesktop.lan (unknown [IPv6:2a00:6020:47a3:e800:271c:c6c5:9fde:77cb])
	by bkemail.birger-koblitz.de (Postfix) with ESMTPSA id 4C97B4A1A4;
	Wed, 16 Dec 2026 05:16:14 +0000 (UTC)
From: Birger Koblitz <mail@birger-koblitz.de>
Date: Wed, 16 Dec 2026 06:15:36 +0100
Subject: [PATCH net-next v7 1/2] net: usb: ax88179: Make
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
Message-Id: <20261216-fcs-v7-1-a6a4e379126a@birger-koblitz.de>
References: <20261216-fcs-v7-0-a6a4e379126a@birger-koblitz.de>
In-Reply-To: <20261216-fcs-v7-0-a6a4e379126a@birger-koblitz.de>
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

