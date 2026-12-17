Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.97.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511943;
	b=TwY0ogk3HQUMYx5eTZv88Ss7vv6zTePJrKzfrguVL/zg4Cl2/h+DBAUVjwd0JLnSTtRz
	 Af8dt5rGr7X8G0vAgaItp8Jha4HIZq+7H6K+2FrMhrnQ19hfoEL+DQTLEby+bt3yX25rg
	 XDJmpuSgz7wsLQsSfXroGrLvjyrzQBzQPXYtRhqpTvnmWbY1zAsnqLODB9SQ7n8Cu+CIf
	 1vuQTJn8daymmjrfvU9mrk6iTgC1mfynDDlI80QccBWFp/XiqUY7wPF7t5IOFaEb/vsD9
	 iKS93m4InUD1/ZgCvwfeUaRcF2fz6+UiuWEmb7RyCDs/MTz+3vjEeqKOI1xKRxZtwaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511943;
	h=DMARC-Filter:DKIM-Signature:Received:X-Spam-Checker-Version:
	 X-Spam-Level:X-Spam-Status:DKIM-Signature:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=kUBxOFgcRuAiqpv4CpQyDI1W8xVJ+K/S2W+xbsY687M=;
	b=ICmuqm4TQKZZaY9SVeJ4r7avyWaR3Camq1oolTQu62O6Vg4uNOvD2wRyGgw5Js1Fncbx
	 P1RFYT7/whWExSMALG7NWzUgtBQko2EOKhL/QPEH2IIwenhgr6YIu7AETNHlX+uxNkWQ3
	 MJ6N5CQVvSs/MP6k/6VclRhIjUsQ+w0cyA+r7dqqKnMhx1ekY7a97vqaMMl6NR5zF60dw
	 SP/9drs711pJIXbpaXSJIi1djKa4NPga8nDBBUcQBJtQ+iPGywSMHJpHJFp3Hbr2j87pL
	 GTHurwmnlcJSUM/iq7w7i4JrrpQ36EXZ6WJdYMSJ/az4ux540CyF7cl1E+86iK7E2dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=birger-koblitz.de;
	spf=pass smtp.mailfrom=birger-koblitz.de;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=pZGjOXL0;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=Fm37Z3nd;
	arc=none smtp.remote-ip=23.88.97.239
Received: from bkemail.birger-koblitz.de (bkemail.birger-koblitz.de [23.88.97.239])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10B3A606A31D;
	Thu, 17 Dec 2026 12:52:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10B3A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=pZGjOXL0;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=Fm37Z3nd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1797511933;
	bh=iANoawxQfAVoY4LhzFCwcVDWQFXqURpfoqzdj3ItjMY=;
	h=From:Subject:Date:To:Cc:From;
	b=pZGjOXL0bWULWIOm+5DXW8awxS+GPsZc1iSYSN5vXYV1vhJdi2SXPyuzo/WVtLxvF
	 lKT23CQACA62OEokJuT4dxjPQP389rJf8MCRNNOMpxUbgzDSY2cNFfGeqb6gAknqiq
	 wGE//1JO5ExWbpIde1l5c2W8C7dNgUhy7Ka94A30RQeJPDWNmimpNa1MqjDSqdrJRt
	 /umQDUKovljyXtbHv7x1FcKmmu4GlIIZdgCUIBzk2Sg3uTmz1zdhKYS3bS3fK4r3sV
	 zhCzoKxk6W4xSSEx75NsrDrn8d9VkRTadzxH1U05fEGYJdAJAmj2ESNwgu5Gu3Ss6l
	 ABgzEz6BxiwcQ==
Received: by bkemail.birger-koblitz.de (Postfix, from userid 109)
	id D5DDF4A1DF; Thu, 17 Dec 2026 12:52:13 +0000 (UTC)
X-Spam-Level: 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1797511931;
	bh=iANoawxQfAVoY4LhzFCwcVDWQFXqURpfoqzdj3ItjMY=;
	h=From:Subject:Date:To:Cc:From;
	b=Fm37Z3ndGiUn8KPL8dc+rXulLvvm19Wt4O51Szf++wugdh+DSjr3dnDzffA0mPX5z
	 714WMDTxfU+sqUlT0zNmiNiIQZCId+iu5lGim1r5YAneGjztTg1/jp7H5lJvWQJHa0
	 mGahIgg7+cK5PpjDxyM1bK2ErJ9VwUB4KBrUrEdMinKonCNoCDwsrqTgC9DdntxwyP
	 rbUusVHaf9aT07guC46a2DRTgmmZEy1yhaP3fpaiBSyeB0s/LvtBOX4YX4/Kaec3MY
	 nKpdysApQJzKnVzCwkahFvTFhtQS2tTupPqRn4Hf2jSZbpX3OXYzM24E1WBZb9YGSY
	 mIXifbrsRTGrQ==
Received: from AMDDesktop.lan (unknown [IPv6:2a00:6020:47a3:e800:271c:c6c5:9fde:77cb])
	by bkemail.birger-koblitz.de (Postfix) with ESMTPSA id C26534A1D0;
	Thu, 17 Dec 2026 12:52:10 +0000 (UTC)
From: Birger Koblitz <mail@birger-koblitz.de>
Subject: [PATCH net-next v8 0/2] net: usb: ax88179: Support NETIF_F_RXFCS
 and NETIF_F_RXALL on AX88179A
Date: Thu, 17 Dec 2026 13:51:55 +0100
Message-Id: <20261217-fcs-v8-0-ff94e9fd3421@birger-koblitz.de>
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
X-B4-Tracking: v=1; b=H4sIAOvaI2sC/3XRy27DIBAF0F+JWJeK4THgrvofVRc8hgS1siNsW
 Wkj/3upHale1MthOPdKcGcj1UIjezndWaW5jGXo2+CeTixefH8mXlKbmRQSASTyHEfuc4xBe4s
 pAWs3r5Vyua0pb6ynifd0m9h721zKOA31a42fYd0/kuyaNAMXXERNiQSYkM1rKPVMlX8M4bNM3
 8+J1pxZ7m23WdlsRpEwgDAeDq36s1LAZlWzGJUxHdgAlo6s3lu9Wd2sktaq0A6jgyNr9nZ7udk
 0G5x21nl0Ossji3vrNou/vVYJqbIEhYe9dmfh0Wub9eg1Kdu1b/T/2WVZfgAI3PK7EAIAAA==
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
Changes in v8:
- Use mutext private to driver instead of RTNL for the synchronization
  of USB writes to AX_RX_CTL and AX_MCAST_FLTSIZE to prevent deadlocks
- Link to v7: https://lore.kernel.org/r/20261216-fcs-v7-0-a6a4e379126a@birger-koblitz.de

Changes in v7:
- Prevent autosuspend in ax88179_deferred_multicast_write()
- Add cancel-work in ax88179_stop()
- Use RTNL to have consistency between rxctl-shadow writes
  register writes
- Comments updated to be more clear
- Link to v6: https://lore.kernel.org/r/20261208-fcs-v6-0-373023f21361@birger-koblitz.de

Changes in v6:
- Do not recalculate AX_RX_CTL_DROPCRCERR based on features in ax88179_set_multicast()
- Correctly initialize set_multicast work and rx_ctl_lock on AX88179A
- Cancel set_multicast work before stop()/suspend() stop RX
- In ax88179_deferred_multicast_write() use locking to prevent buffer tearing
- Use spin_lock_bh() instead of spin_lock() in ax88179_set_multicast
- Also count packets without AX179A_RX_PD_RX_OK as errors when they are not dropped
- Link to v5: https://lore.kernel.org/r/20261206-fcs-v5-0-b84878a684f2@birger-koblitz.de

Changes in v5:
- Put all fixes regarding AX_RX_CTL_DROPCRCERR into first patch
- Protect AX_RX_CTL writes via spinlock
- Defer multicast register updates into ax88179_deferred_multicast_write()
  work so that they can sleep
- Link to v4: https://lore.kernel.org/r/20261204-fcs-v4-0-32773b612c81@birger-koblitz.de

Changes in v4:
- Add locking for changes in rxctl
- Include read-modify-write changes to rxctl in commit message
- Add comment to explain AX_RX_CTL_DROPCRCERR behaviour
- Link to v3: https://lore.kernel.org/r/20261201-fcs-v3-0-6c355917b17e@birger-koblitz.de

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
      net: usb: ax88179: Make AX_RX_CTL_DROPCRCERR setting chip dependent
      net: usb: ax88179: Support NETIF_F_RXFCS and NETIF_F_RXALL on AX88179A

 drivers/net/usb/ax88179_178a.c     |  9 +++++
 drivers/net/usb/ax88179_lib.c      | 66 ++++++++++++++++++++--------------
 drivers/net/usb/ax88179_lib.h      |  7 ++--
 drivers/net/usb/ax88179a_devices.c | 74 ++++++++++++++++++++++++++++++++++----
 4 files changed, 120 insertions(+), 36 deletions(-)
---
base-commit: eb6d6c80d35449c27471b1874f13066c09a8964d
change-id: 20261126-fcs-afccb4a76dd1

Best regards,
-- 
Birger Koblitz <mail@birger-koblitz.de>

