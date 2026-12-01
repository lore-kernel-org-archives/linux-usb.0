Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.97.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145457;
	b=0VSV3Xr1XqozPRmgYOL/heOjqjcjSaI+1DSR9x4rADbg8uebVHe9s5sM6dBhM1DHJByk
	 kiWIo/y2+KoWEzsvyvc6Dpwki518J0A/7TXAwmeQCqxsTBtNm3rXvPs002jP0kx7mSEXF
	 /jNKmZR/dZdEtkMH7Z4Auw+nwbDJA7iPsWKpoJwGLaSEojSf3QEZmACDmGUDfytmvMVkt
	 ji542D+lH1U7vQynWsNVcDZVdche3/TlAV0RuXDurH2ztuEdk+EryrRY4bauBhxApqg04
	 ITHI9c6njSluSJo/Foyt4l1RQD25WPoxOqKPkqy+YFXP7qSQEjznhKjXJikjQ+bSfog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145457;
	h=DMARC-Filter:DKIM-Signature:Received:X-Spam-Checker-Version:
	 X-Spam-Level:X-Spam-Status:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=Jkvu+WL+sUTs9MfKTRQT9i5cNn0grWD/1U4cG54rYok=;
	b=h5X1qKTiPYXYX+wMh8IYAdE8vlRy9vHTwDm0tyobswaxdueY4ZYLhvxC1Ejh6JSeCGwS
	 Vyem63KBPDLvV4NbhhsXgGSHHMzPlV3WrthvesMkufYoxwkM7RvsZrUBDQ9v0+sdh2GCI
	 D7O6iPruNJ3jzr/zs3CfXT4Qm/WvAnQiSiz1nMD+PCHuMZD1tEJ0UVQB4cml63CyZkdVM
	 1sXVUSEIaheyf6rMNwVFEYAA53+eQbZikJYOwZoftKUyeIyaFAmVoKSAaoRllqY1j2dNy
	 gn91qtYwhZZDZuhns75br5YPKfx1NzFu/vQmPFMS335eF+K0VffJHl2u5NqRqHbr4Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=birger-koblitz.de;
	spf=pass smtp.mailfrom=birger-koblitz.de;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=Vy2CsMNd;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=z7ZPdwH3;
	arc=none smtp.remote-ip=23.88.97.239
Received: from bkemail.birger-koblitz.de (bkemail.birger-koblitz.de [23.88.97.239])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D59E606A320;
	Tue,  1 Dec 2026 17:17:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D59E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=Vy2CsMNd;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=z7ZPdwH3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1796145455;
	bh=55Z1oNXmEc27Dw4ChoGksQlGTGCCqVMWi3bOfNGgwVs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=Vy2CsMNdwpadvOWd5baxaIJTTSnLzFA85UcSN/pHXKaGBRfswlwYzWwKt0vo6rZf+
	 msvach5TbMW41b/A2c1iaNur+qbkb+L9rVWZlaVDtUGrSW0wBMfZ07YCVKyHJW7Ziw
	 5I4URwwmMALoqYrjqPnDMjzfhpHpeq2Pxy3M2WXWIExd6DMs7f29EXB2/OjX4RfF6w
	 emg9wECJD4SI3V4PdQ5ep2KDEN6wsqeVu5ZqvDJ0bRO7jNvvXaBn42BNjnlWFu82T8
	 1Q3yQZjbxJdO8dR0LPFBmauCBE+cGB4Rzj4ySEGpimBsazFM6oOaV/d/yUXdB5gP+6
	 scyhWo0o3k7kw==
Received: by bkemail.birger-koblitz.de (Postfix, from userid 109)
	id 0B85E4A261; Tue,  1 Dec 2026 17:17:35 +0000 (UTC)
X-Spam-Level: 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1796145454;
	bh=55Z1oNXmEc27Dw4ChoGksQlGTGCCqVMWi3bOfNGgwVs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=z7ZPdwH3NqlVhdQknAuxFupUdt8hNcwd+B+T8UFYJFYTMo5yJTcDFPr1RsopLZ5+W
	 ansiiIMibQI8sJaxQbKg/0DXgnYedtSGGJZPyTmZ7FYQELo7nLyth9RrtWn/DY7xLB
	 TcDkZ0fasUQKy/11oWCN6+9Sn2izfHhAUF0iT4EIs3xrk7FcIewIAn60ABCkHqWsgW
	 cdFiYMqPFW3LnB1vbqsC1cz7wJi/JvWmTXeCMFRX8bKwk0S1cYLwP5sMdv8EBCe2c3
	 XH6Tk95lKJ9zrUaI0RbEqs6quYYCj8lhHqXai8Y+/STDSN/bsIfVQwEI6RM/DlY39B
	 hs/a/bU0RfBAA==
Received: from AMDDesktop.lan (unknown [IPv6:2a00:6020:47a3:e800:271c:c6c5:9fde:77cb])
	by bkemail.birger-koblitz.de (Postfix) with ESMTPSA id 061D14A25D;
	Tue,  1 Dec 2026 17:17:34 +0000 (UTC)
From: Birger Koblitz <mail@birger-koblitz.de>
Date: Tue, 01 Dec 2026 18:17:29 +0100
Subject: [PATCH net-next v3 1/2] net: usb: ax88179: Make receiving FCS on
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
Message-Id: <20261201-fcs-v3-1-6c355917b17e@birger-koblitz.de>
References: <20261201-fcs-v3-0-6c355917b17e@birger-koblitz.de>
In-Reply-To: <20261201-fcs-v3-0-6c355917b17e@birger-koblitz.de>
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
 drivers/net/usb/ax88179_lib.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/drivers/net/usb/ax88179_lib.c b/drivers/net/usb/ax88179_lib.c
index 821ee9cd8ded1b8f1e425bcef493fb175ed30376..353b3a74793084085c42c1068caf5922e0681ad3 100644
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
+		rxctl |= AX_RX_CTL_DROPCRCERR;
 	if (net->flags & IFF_PROMISC) {
 		rxctl |= AX_RX_CTL_PRO;
 	} else if (net->flags & IFF_ALLMULTI ||

-- 
2.47.3

