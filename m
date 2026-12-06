Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.97.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796558925;
	b=OO+lpEVcEn5jXmTyhdTc5Erp+yi47xC5+Mjcr6VR0izkM7zfHZKW6b0yPUovYMZeQd58
	 n7Ae97PQGcO446zS4T15xnXEfBqu8FbEgrw/Y/4FG6xhw+lSD0L7vYamrmevxslQnwTfw
	 1+U+k48unavWmYO5RQwF/k+hrrIAkVv0nyQdelZLliWUVJMzyc1aB2461YaUuozzosNoQ
	 4niAABKMlPLNhPxKzYsYwYEMz80OyVkGAEdOvQE1eBvzcSmP1bIS+Dh8Pa5QAVBcknAsm
	 tDM3dTgCmKWh7EFwVkGDqFR69xj3trfwPqfpxp5IagYxIpKXC8FKoPXcK24KR8lH9KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796558925;
	h=DMARC-Filter:DKIM-Signature:Received:X-Spam-Checker-Version:
	 X-Spam-Level:X-Spam-Status:DKIM-Signature:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=qEGVlW6GdjJX1cw650d/om8+7Mf4dtIImYNj7obl5QI=;
	b=f9zMfYbd+N7+UoXuOg3uSIWyx4t90qSl1g3RYIkYnE4oNQscn0yEDE1CVOX586lCmsa5
	 kRsMdDcaIHUsm68HildKqzj1BKnQ2qJzk0O8lIUnscypQySXekVqlfiGK1/dtbECvwWyd
	 eRC4Fpsrojpqlj+4o9dsOg+ZnYycVJ9t/ksyseCw0JR8mdqoFQ6ja0gTh+fUjxVaXiGsA
	 LkX4qeyxxGYmTGzPM8/H2avTT/x9PijnyqAkc0EdhyAOEjjLns+KWxcwPKlygxOo30upL
	 VYXNHFhzH2ozovx/6cjT7WNZ4iVjq4vIUi3CDS9csv+5zIN57/xNOHDFTTlsyYiSsiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=birger-koblitz.de;
	spf=pass smtp.mailfrom=birger-koblitz.de;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=RxMnWUcc;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=w0dzHRCf;
	arc=none smtp.remote-ip=23.88.97.239
Received: from bkemail.birger-koblitz.de (bkemail.birger-koblitz.de [23.88.97.239])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B81EA606A31F;
	Sun,  6 Dec 2026 12:08:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B81EA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=RxMnWUcc;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=w0dzHRCf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1796558923;
	bh=quGIS9tbcBTEhF/oc5cvmLI0VEiQKkPDU6GmRrh4i80=;
	h=From:Subject:Date:To:Cc:From;
	b=RxMnWUccB9F4+K/P4kMBTQXCLH1smkpDxrOd4ybuy4SWXxjaCYheFvRD9j4rE3Xsj
	 tsA1cniCe5mE0dZOyunWXJIUmWs4LuWuiM1yxoa27oX0s5RmGNy+AaqwC9U1M/NRUk
	 lnSHyPC6v6s/jNDEV+cROD9to+W50AAFwMVLVP46OD6TsV4uDls9V6PCm3CgIy5RBC
	 6XwIaoH/M7BTzcfn6e4XNRp9MN6vGoxRPSeD7zJAxVPi3Ge8Z0xR9koEs8/IIYApzF
	 U1Ypp6RAWOMGH6Z3h3TWdz/0uHjZFgUM5UlyTBmdSWurkWPSyXfscsugIlwMLHdOqV
	 Uil9ELC4facWA==
Received: by bkemail.birger-koblitz.de (Postfix, from userid 109)
	id 3441B4A2C8; Sun,  6 Dec 2026 12:08:43 +0000 (UTC)
X-Spam-Level: 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1796558922;
	bh=quGIS9tbcBTEhF/oc5cvmLI0VEiQKkPDU6GmRrh4i80=;
	h=From:Subject:Date:To:Cc:From;
	b=w0dzHRCf+M/kT/Lmq0p8+77ePb7ERZcKrtXF+B+MYry3zSJf+r34Lo3jJZmT1OnyA
	 r6IiKenuDCU2jFpKuXDmi9t+6/txw5D2U+5Mt/DJ71T4GQLcNvvuB1tHToK/f+FWU9
	 LkY7fHbLxYQeyn6sqOFikBmiGJ3zCb6iORQL99dMORqH5HS6xrwXwDiUOhIIT9FZYZ
	 lSmjOLg6JdmfQWHTnDY2JUL+dnJu79ccPrl2eWDTsdUyxRV7jX2nhYIgPLgsgLC6VI
	 SWSii1l1tMRPWkA1N97VADcKiymSeWIe8J5TewpJcoRLLAkn0OUDPlgzlollfVoIiL
	 k67KEwDgH8eVQ==
Received: from AMDDesktop.lan (unknown [IPv6:2a00:6020:47a3:e800:271c:c6c5:9fde:77cb])
	by bkemail.birger-koblitz.de (Postfix) with ESMTPSA id 62CBE4A2C2;
	Sun,  6 Dec 2026 12:08:42 +0000 (UTC)
From: Birger Koblitz <mail@birger-koblitz.de>
Subject: [PATCH net-next v5 0/2] net: usb: ax88179: Support NETIF_F_RXFCS
 and NETIF_F_RXALL on AX88179A
Date: Sun, 06 Dec 2026 13:07:51 +0100
Message-Id: <20261206-fcs-v5-0-b84878a684f2@birger-koblitz.de>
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
X-B4-Tracking: v=1; b=H4sIABdQFWsC/3XMyQ7CIBCA4VcxnMUwrOrJ9zAeCgxKNK2BpnFJ3
 11CTezBHmf5/jfJmCJmsl+9ScIh5ti1ZVDrFXGXpj0jjb7MhDOuAbimwWXaBOesbIz2Hkj5vCc
 M8VErR9JiT1t89ORULpeY+y49a36Aev+WTC0NQBllTqJHBsoGdbAxnTHRa2dvsX9tPNbOwOd2N
 1lebNDMawtMNbBoxc9yBpMVxWonlNqBsWBwycq5lZOVxQpujLBl6bbwz47j+AGC3GMyXAEAAA=
 =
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
      net: usb: ax88179: Make receiving FCS on AX88179A configurable
      net: usb: ax88179: Support NETIF_F_RXFCS and NETIF_F_RXALL on AX88179A

 drivers/net/usb/ax88179_178a.c     |  6 +++-
 drivers/net/usb/ax88179_lib.c      | 41 +++++++++++++++++++++------
 drivers/net/usb/ax88179_lib.h      |  4 +++
 drivers/net/usb/ax88179a_devices.c | 58 ++++++++++++++++++++++++++++++++++----
 4 files changed, 93 insertions(+), 16 deletions(-)
---
base-commit: eb6d6c80d35449c27471b1874f13066c09a8964d
change-id: 20261126-fcs-afccb4a76dd1

Best regards,
-- 
Birger Koblitz <mail@birger-koblitz.de>

