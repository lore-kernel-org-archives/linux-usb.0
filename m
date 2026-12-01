Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.97.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145457;
	b=GJhjV7RVz5o4jmRsaylvCxwJeNAZ0t8kmmUnG/nHgCVvWFCdE56K5eETBklA9TJpfK6L
	 uBwPu0lmDcZSIDuIvu7iWn+X5Jeuh9i2aJ+K4+O0G8his65RQZhpXEuhz4A5ZkgttN9DU
	 yqDEBmn2t4GrOXUeKob/R1D1BQd6RDt+i834bgMMS4g+IHeljEM6PkW+BN/NPJm09RO+P
	 cmsgciOP+4/PdQ2kBnQABVawGpJDqi0PDtWI9vcP5IDKu05ji36/tVU6dBx2/Z7BlCgeq
	 GWDLlgACZVyqePfwhYd5R2yA3FDprjwYjo/2qml0ccU1vN1AOGVhF/uh42z8aK8dk5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145457;
	h=DMARC-Filter:DKIM-Signature:Received:X-Spam-Checker-Version:
	 X-Spam-Level:X-Spam-Status:DKIM-Signature:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=S2A6+p98ZrOKzYfPDZQYnKEbPdaPsZe+JZ9nIWPho8c=;
	b=J1t4r0bYsiG3YS0Sm/hQmoXYVgLd4jDfRnb82hrWBeTm5j7rNFIYIfTXvrNXPEljQdK6
	 0Mcqx6jglVDqMzMzEnqYE4PAWzPcxOIrnVk9dSM7RKUKKGLOh7HHv9FvpmJ2jv4WBLCwk
	 4JhYaYacNQupiiTTcyK1Eowfez9GB6zivbJhVvn1oe9qyKlu07o/xWWNG+C7h9GTvlJwW
	 aZbX/Ih0wIeh9A7HCEH4K4r/AUyJ+7cdV/X2JOK+2gYwn4M1QQ1mf+Flecs/HEoyih1Sd
	 ldmOopkz86yoxoEYebaqiwv+rch8hOhhWbhExd8mRhD7DQ7fXNSmK7XIkvnDUkz5UCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=birger-koblitz.de;
	spf=pass smtp.mailfrom=birger-koblitz.de;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=MLnVYxjt;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=jrTtpZJV;
	arc=none smtp.remote-ip=23.88.97.239
Received: from bkemail.birger-koblitz.de (bkemail.birger-koblitz.de [23.88.97.239])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 665B9606A31A;
	Tue,  1 Dec 2026 17:17:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 665B9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=MLnVYxjt;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=jrTtpZJV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1796145454;
	bh=R/mK+AjhkvhlYXmkx3gSLfnAqavl+zhtpajklX1bqc4=;
	h=From:Subject:Date:To:Cc:From;
	b=MLnVYxjts2CARvOdnmLBmuuRfupH4+uNeO4lgOMyqZUqPKztSl9klQhTNVgDrp1fC
	 XHxJ+Dq2oDUtzm1Zey3+d8wasLUYsCbFzBcDR0PvNaJIfywfezjVmXihrKpS+3dRLK
	 +h8yUQ2cio/XaEADztNq+ol8kQbLxUiKykuXMtfwrZ8+JUeSrBNikfkw26X309FkxA
	 7mptDxghcB5t0Wo4QKqXqKzecjIwv46ism8w7al/ZUeyc8OonqV6X1xZkb/8PVwKF2
	 HzeI53z7iNJ34CURIC97VbNaWhiAHvNYcPxE1RpC/Rqw4LxYMR7BNzRXlJev5kM2e6
	 ZUScuEXB4E1zQ==
Received: by bkemail.birger-koblitz.de (Postfix, from userid 109)
	id A92824A266; Tue,  1 Dec 2026 17:17:34 +0000 (UTC)
X-Spam-Level: 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1796145453;
	bh=R/mK+AjhkvhlYXmkx3gSLfnAqavl+zhtpajklX1bqc4=;
	h=From:Subject:Date:To:Cc:From;
	b=jrTtpZJV7lq6AuTfXyBs3iR/UwvwJRGdf4cvlIPCIR/6FReRF3hyFqxBE9unxZy6l
	 WKgIZK9UVvuobcpAJq2YHwKlrQXSDtLIl45mwnkK9C5YEgxV8ijl0F+J1yWpvQS5iL
	 XMK6TrJ1t5MnTEr1ijybaB72wXEsVmOcPg0gx/KqRARh7O7bQ2wjNGMaMxfdNq7oki
	 6I6lJgbPAxOQ3YyKjPkKnPX2DhKOX93ozGAyH48eps3V/yEJP7/Q04x/ryli0GmAAM
	 BtvT01mgtIfcuFFim3opHqF8NU/tq+BuQ6pSaCaqwc2Pfrcu6YF+fut2wM1kFGWwdO
	 ghtvoFhocaWFw==
Received: from AMDDesktop.lan (unknown [IPv6:2a00:6020:47a3:e800:271c:c6c5:9fde:77cb])
	by bkemail.birger-koblitz.de (Postfix) with ESMTPSA id B91E74A25A;
	Tue,  1 Dec 2026 17:17:33 +0000 (UTC)
From: Birger Koblitz <mail@birger-koblitz.de>
Subject: [PATCH net-next v3 0/2] net: usb: ax88179: Support NETIF_F_RXFCS
 and NETIF_F_RXALL on AX88179A
Date: Tue, 01 Dec 2026 18:17:28 +0100
Message-Id: <20261201-fcs-v3-0-6c355917b17e@birger-koblitz.de>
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
X-B4-Tracking: v=1; b=H4sIACgBD2sC/22Myw7CIBBFf6VhLYbBlkZX/odxwWNoJ5rWACHVp
 v8uQRcuXN6ce87KIgbCyE7NygJmijRPZRx2DbOjngbk5MpmUkgFIBX3NnLtrTWt7pVzwMrzEdD
 TUisXNmHiEy6JXQsZKaY5PGs+Q+XfUl9LGbjgwrboUEBnfHc2FAYM/DabO6XX3mHtZPnrHj+uL
 K5XwikDotPw19227Q13SeHv5AAAAA==
X-Change-ID: 20261126-fcs-afccb4a76dd1
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-usb@vger.kernel.org, 
 Benjamin Larsson <benjamin.larsson@genexis.eu>, 
 Birger Koblitz <mail@birger-koblitz.de>
X-Mailer: b4 0.14.2

The AX88179A-Chip family supports reception of the FCS
at the host. This is configured by enabling the AX_RX_CTL_DROPCRCERR
flag in the USB-adapters RX-controls. For AX88279-based adapters,
the flag has already been always set in order to receive
complete frames, however, the FCS is not necessarily usable, as it
is only part of the transferred up-to 8-byte padding area, and for
some frame-lengths only 2 of the 4 bytes of the FCS are transferred
to the host.
    
Note, that the AX_RX_CTL_DROPCRCERR flag has no influence on dropping
of corrupt frames already by the USB adapter, even corrupt frames
are always transferred to the host.

Add Add NETIF_F_RXFCS and NETIF_F_RXALL features for
the AX88179A and take a trailing FCS into account for MTU
verification when checking packet length in rx_fixup().

Also add code rx_fixup() in order to Count dropped packets and those
with incorrect checksum.
    

Suggested-by: Benjamin Larsson <benjamin.larsson@genexis.eu>
Signed-off-by: Birger Koblitz <mail@birger-koblitz.de>
---
Changes in v3:
- In ax88179_set_multicast() make sure the behaviour for the older
  AX88179 devices is not changed
- Improve error checking in set_features()
- Improve lower packet length check to take FCS into account
- Link to v2: https://lore.kernel.org/r/20261129-fcs-v2-0-f60d6b105a15@birger-koblitz.de

Changes in v2:
- Do not clobber rxctl in ax88179_set_multicast(): read and update it
- Use netdev_features_t for features in rx_fixup()
- Do not include FCS trailer when NETIF_F_RXFCS not set
- Count rx_errors together with crc_errors as per definition
- Link to v1: https://lore.kernel.org/r/20261127-fcs-v1-0-0c4ede015bf5@birger-koblitz.de

---
Birger Koblitz (2):
      net: usb: ax88179: Make receiving FCS on AX88179A configurable
      net: usb: ax88179: Support NETIF_F_RXFCS and NETIF_F_RXALL on AX88179A

 drivers/net/usb/ax88179_lib.c      | 14 +++++++---
 drivers/net/usb/ax88179a_devices.c | 52 +++++++++++++++++++++++++++++++++-----
 2 files changed, 57 insertions(+), 9 deletions(-)
---
base-commit: eb6d6c80d35449c27471b1874f13066c09a8964d
change-id: 20261126-fcs-afccb4a76dd1

Best regards,
-- 
Birger Koblitz <mail@birger-koblitz.de>

