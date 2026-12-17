Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.97.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511942;
	b=uyCW/e8sax3KFQaN/rWHPcYlmgu4N4dD2viFaW8lmgyXPwHBzWbjUEf74bXRzpRR2SOu
	 Vmah4fzfWfbUcae44Tc2kmnCOc7hAm+x7x/q2ox0hecYCojmgjG5Yqsuwk321dxte26YR
	 FnQ5ZJRE8APRMb0JscgXksyvDrlPSyqkBVI7PL8I+/NASx94ElB1VAcz1wsFqyqWVjN7x
	 gSnH8jN4yIWHCaFBRFXKo1UhBIra7XYJuKI0uQfYats3s2O4cFW/pxcmg/3AvKU7MufzW
	 VMJaOw8SMnBk/OtP+5xq8IlbcaZB1M9nzmrt3Mni6hkboTJjhTnwFSpXdNB2Y0xC+FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511942;
	h=DMARC-Filter:DKIM-Signature:Received:X-Spam-Checker-Version:
	 X-Spam-Level:X-Spam-Status:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=LM1zapkUnoV4j5wEAbXMaDPzADz+tx5Yo1Xbm2YhzXM=;
	b=W1qf1DV/mjEsBHgBsTbMUkRbx6c6itLNeSTlv4LHXEVj4+gF3/43kh7SAL7C5kmFu6NR
	 rLRFl1JJ6ifxw3wAQZ3Yl10y1+rndVxAraEuT9nsvX+eSrbYnt3uR9/1RYA8JwLTlXPDT
	 KmUu+Ya+SOAaOOvqeYQXLA4TnINmlBzHdKTp6wcATAfxAUlXS59pZXGnoj5E21McMpJOY
	 9lf+8/gJ20VZGo2kctFUXPqtb4wc7kqBpaefVT+EfVpq4bdh9gPsxY0udkozKR7bmkkXH
	 9W75dJ4jDx64UlxIbp5yM7EZaQU05jjZppax9cmMhq65eX9QsQUJ6FtxL7OEKPPjmnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=birger-koblitz.de;
	spf=pass smtp.mailfrom=birger-koblitz.de;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=e8Xsnzsk;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=lpzg6s6L;
	arc=none smtp.remote-ip=23.88.97.239
Received: from bkemail.birger-koblitz.de (bkemail.birger-koblitz.de [23.88.97.239])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10BD4606A323;
	Thu, 17 Dec 2026 12:52:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10BD4606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=e8Xsnzsk;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=lpzg6s6L
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1797511934;
	bh=DzEtPimqfcx8JrlQ2bk+YhhGIXjEJwmYRTCp6ro5R/k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=e8XsnzskvaUfrQPncyUS2rLsZzQ4v7xGSSA9blx6XFGhPJpO13bQgfoNRIAdnGPxl
	 ZUgE5b7L76JobgZWobiuB7UTSOu80eIxLO4vKDYYFaIthtFF3KXBW/Bm1fCk0tB2ro
	 bqETZyjjDcnrJIQPprHRYOALmduItTXAFdvKbS3aoKO09uxWt4+6nQ99nmcEJARWCR
	 JpgvtSWRvb6AgKUH+dPjkujAojsli3JiXQHIU/K7dSgyG8D+rgjfSlHroWStYPIrRb
	 BDaxRhY9wbAK8WaALxvCmqzNoDHfWHOwk5fgl7t+z3amZ1IRo5ZjVyuFWMytCvRkDw
	 cptUGzBuST90w==
Received: by bkemail.birger-koblitz.de (Postfix, from userid 109)
	id 05BA54A1E0; Thu, 17 Dec 2026 12:52:14 +0000 (UTC)
X-Spam-Level: 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1797511931;
	bh=DzEtPimqfcx8JrlQ2bk+YhhGIXjEJwmYRTCp6ro5R/k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=lpzg6s6LhxBDj82K0b0KXay6Qvisst0k67N4dWBP9P1tCUHAsgRnlm0RG5Ppyz9E4
	 a1Q7Hk1S38BybwMIrrqIpd+maoeLp4NF1qbCCGlVsx7rfPz8AORmDN4IbjmTqjzqZf
	 emE5cc3mvrGL6788OeLHa+uzN7psIYyuDumfJmolNd7JkWuXUcveySIf+1KJajs8Fb
	 wIyIM029FGY0VwipQYtkVXRpNsK+EPWEF3wanU5UZbAq4nfTkUMxD1oFo1yJebadWI
	 9Q4jd4DF9j+7ZZJah/aFXIalqQPnoz7LquGf90YO127TWUujiBN1OJVZQgCG4i8LYT
	 HvlAsQnNkQ9ug==
Received: from AMDDesktop.lan (unknown [IPv6:2a00:6020:47a3:e800:271c:c6c5:9fde:77cb])
	by bkemail.birger-koblitz.de (Postfix) with ESMTPSA id 102B74A1D3;
	Thu, 17 Dec 2026 12:52:11 +0000 (UTC)
From: Birger Koblitz <mail@birger-koblitz.de>
Date: Thu, 17 Dec 2026 13:51:56 +0100
Subject: [PATCH net-next v8 1/2] net: usb: ax88179: Make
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
Message-Id: <20261217-fcs-v8-1-ff94e9fd3421@birger-koblitz.de>
References: <20261217-fcs-v8-0-ff94e9fd3421@birger-koblitz.de>
In-Reply-To: <20261217-fcs-v8-0-ff94e9fd3421@birger-koblitz.de>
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

