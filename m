Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.97.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398177;
	b=ZpEHBwTzbGAsPmoBclBuj2ClUgEXtWnVZCKV5oLarNMYTphDv/za07ZhR0tNL5MTk03S
	 a2MvpQzlsrcoIIOXloJekq+IbZ7KyV5BBFu0xbNzYYDKTZDvmnHyD5QdUhMcKjFIz5Llt
	 YRE3umdLJNHzfkrNzS5FL1IQXOxPDPSxocN/TeunXdFo27R0WBVh/VgNu0xjD65rOE1XC
	 XqLoM6a3AVZz3peEiG3G/DI/KhcfPmatzXP1tLKuMh9xOj9dZAhKWNA2nLsqaxjeOGO18
	 DKOGGMmA4bW4VoD1nyTb2MK0v5LGH3niklUuIeJGAdk0z/O904PmZPMrwVeokVoh2Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398177;
	h=DMARC-Filter:DKIM-Signature:Received:X-Spam-Checker-Version:
	 X-Spam-Level:X-Spam-Status:DKIM-Signature:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=pbSDttK8ziknyKzsiB1vqrPr7A2gPQYsZZvL1XH3g8o=;
	b=JCNvxoNNBoF6Xdhp3lGRZ5XqaB7nOyh6IejQw3WgJGkh0Eh5dCw9EfTS688QWFP5Aoe6
	 JTDibE+WVozck5zhECiQ+kYBF3dxIM/Zxj4U2gM6hLcnX2JvO7kY5zdyadwZL/Pj2vr9F
	 6z6hU301waXMZpXFK46TAoWw4brGEwL5k8Izikp6UuyfQEp83F/Seutjcdh9sFIeZYJX+
	 xhT+iGjNqWZUOlICOQoTZ9vmGZGG3AF/VXp4+kmnbmy/Fq1QlUqGg6wW4/m6drEjTDixT
	 wGeggjDghCsXdNt2lZcXHW1qoGJhCP+iD7Bmnyp4czsUTvOWiNdn/EOHW0OgpVtEpPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=birger-koblitz.de;
	spf=pass smtp.mailfrom=birger-koblitz.de;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=iQ957nwZ;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=RZgWabBQ;
	arc=none smtp.remote-ip=23.88.97.239
Received: from bkemail.birger-koblitz.de (bkemail.birger-koblitz.de [23.88.97.239])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1052606A31D;
	Wed, 16 Dec 2026 05:16:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1052606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=iQ957nwZ;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=RZgWabBQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1797398175;
	bh=Ifrv9mfBIdQO9SX5SrKeKY7b2G16kOTB+JJnO1MpPno=;
	h=From:Subject:Date:To:Cc:From;
	b=iQ957nwZ8I53xrui63DmSEgJ7Qav0+DJq4SIboHWkmlOEadlVAfODoXO63ejZ2bOi
	 cmggvQsyGb3hc6utgqONuPKZ+ihHeZW8HR0TXb3cDvwFITjUTR16auYMJCTVU516qQ
	 crMZaQKubMxjj/lqGJ+27jwjw22SqvajX+Vgh8QLqwaWsImKKAoZ4mI2/+RWu+r9Sv
	 RVIB1IoARq/ODEpO4Pc/qyr9C3wQ5ZXJlqix1jENTcvBN7bGbsL4TbkB7fCEezhUzc
	 lJTRd+qIfa54+cwJFL2YvodNYahlSiebB9rxCanY6gSBkftmPRwRxhNRlc59944DqS
	 F6YdaICIqRZ0Q==
Received: by bkemail.birger-koblitz.de (Postfix, from userid 109)
	id 0694C4A1AC; Wed, 16 Dec 2026 05:16:15 +0000 (UTC)
X-Spam-Level: 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1797398174;
	bh=Ifrv9mfBIdQO9SX5SrKeKY7b2G16kOTB+JJnO1MpPno=;
	h=From:Subject:Date:To:Cc:From;
	b=RZgWabBQiaZ9Zmn+Bpt8O+9CdaOWRW1AlCmFg0DnnTg1X/c7xuYLp0AWvRfr2Un8U
	 SvjFVwvxhB5ZpW9+eTJe8Q12yZP9lWVWzFyMoM10tPWP0KoYEtSw61nZW+RbKcOKni
	 vtz6TdJT7r5PDM9A1GvHwfbnENQFBxfCVr6c61UNd96i34emXHU2hQQD1f1Id5bguP
	 Tg7PZTMYj/tdpC/qtIxumcpL2e3vB0XxgpA2TfkOAb9iXj/MVc5lJVF75wxfC65B3c
	 PMkfp0seMKEwxgSO6zncmBk3vQrpDKlbNA2EGNOb78jIzr3HGvq+LKG19/5nI2VXWU
	 2WOlhV2CxxRBQ==
Received: from AMDDesktop.lan (unknown [IPv6:2a00:6020:47a3:e800:271c:c6c5:9fde:77cb])
	by bkemail.birger-koblitz.de (Postfix) with ESMTPSA id 0E1114A194;
	Wed, 16 Dec 2026 05:16:14 +0000 (UTC)
From: Birger Koblitz <mail@birger-koblitz.de>
Subject: [PATCH net-next v7 0/2] net: usb: ax88179: Support NETIF_F_RXFCS
 and NETIF_F_RXALL on AX88179A
Date: Wed, 16 Dec 2026 06:15:35 +0100
Message-Id: <20261216-fcs-v7-0-a6a4e379126a@birger-koblitz.de>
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
X-B4-Tracking: v=1; b=H4sIAHceImsC/3XQyU7DMBAG4FepfMbI472ceA/Ewcu4tUAJsiOrU
 OXdMQ4SOZDjLN8/0txJxZKxkqfTnRRsueZ56oV5OJFwddMFaY69JpxxDcA1TaFSl0Lw0hkdI5C
 ++VEw5dtIeSETLnTC20Je++Sa6zKXzxHfYMx/k8xIakAZZUFiRAbKJ/Xsc7lgoW+zf8/L12PEk
 dP43p43y7tNmkXtgSkHh1b8Wc5gs6JbHYRSZzAeDB5Zubdys7JbwY0RvjeDhSOr9nb7XFPdeiu
 tsU5bmfiR1XtrN6t/7hrBuEgchP737rqu3y7t1+TUAQAA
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

 drivers/net/usb/ax88179_178a.c     |  8 +++++
 drivers/net/usb/ax88179_lib.c      | 69 +++++++++++++++++++++---------------
 drivers/net/usb/ax88179_lib.h      |  6 ++--
 drivers/net/usb/ax88179a_devices.c | 71 ++++++++++++++++++++++++++++++++++----
 4 files changed, 118 insertions(+), 36 deletions(-)
---
base-commit: eb6d6c80d35449c27471b1874f13066c09a8964d
change-id: 20261126-fcs-afccb4a76dd1

Best regards,
-- 
Birger Koblitz <mail@birger-koblitz.de>

