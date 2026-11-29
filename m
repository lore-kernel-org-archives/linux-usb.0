Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.97.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795938070;
	b=swXopoMMPmYAj6OLGHTy/M2ThE45eB8+vbvHz4GvbF2DB0nuKxj2f9c0tjxbLJDkedcy
	 XUnWD9kvf7H+a/3Dkk0DaPIUHlFSHxbpgDAcTE9F1zNSLBBMmNoQvrbxWz67+IMFEKXIw
	 /i3dJM/fZXLpma4yRzuBTpbg8BEV2epx49NSmZnmSeMF3SCgrJSm1mPs55v5heMwHqBrR
	 081kACmtDhGxMpn75mARTOV+YLmqzpUElT40Fr15gGMVpjm8MrkI4YtebbGima3HLobhd
	 QDuooDxGNLV4DFwc3l3o2djLrn40ujyd67KKlXmg121/WPhWTCmEEiGKawMP36qh8ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795938070;
	h=DMARC-Filter:DKIM-Signature:Received:X-Spam-Checker-Version:
	 X-Spam-Level:X-Spam-Status:DKIM-Signature:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=6BV80jg0lVabNCwzbLnLic5Vhpq4X6U7VQMC349LHKM=;
	b=UVX461AN+tcXsqnwx7yw2aZEpGj78FDCeebH+ctomfUXQSAVNQ+XGl4/tCKKnnWFQwNE
	 Mmw+TrMWEChiTWtaDO+JzgZ1XMuDU5tAzmcXgrW9P/wNsnvGapegvFxpujegh8LYz3JeJ
	 bJJ/DCT0tg2IWolTZR6q/qWoXn6fwnvp1ppq9Jw2UV1+R9LBtCRpR/qalBUQqwOXoQEaG
	 vGGjCS6mPVujvHbCtnhxD2UxxIhqTWz1DliddvhANmyXULcl7xngCVnAvBf7w7iFs6vE4
	 ucw8KrJDp+XItDOaDJ8qmaihXkNYpAzzML+T/IdljISs0TVBmI+qQMNd6J0qAyh3M8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=birger-koblitz.de;
	spf=pass smtp.mailfrom=birger-koblitz.de;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=z27sxsZ+;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=wzLfH7MI;
	arc=none smtp.remote-ip=23.88.97.239
Received: from bkemail.birger-koblitz.de (bkemail.birger-koblitz.de [23.88.97.239])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AA75606A332;
	Sun, 29 Nov 2026 07:41:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AA75606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=z27sxsZ+;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=wzLfH7MI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1795938068;
	bh=7EhMuWWyEtd9FkuwY0TrrdfIaAsR7yXe42FpvlJ7tys=;
	h=From:Subject:Date:To:Cc:From;
	b=z27sxsZ+Z1hZFFrEgL0/Ip4zqlmJAI7lOK0s1GX0FOIF/UpbFs9dzp53fHvMoU84g
	 o7XJd6pePhUjkDz8/S3OrIA+glmjUY5V9LoSwRUd5mm6rQNjzK9D1EE8o0aJmtiQ4e
	 dDTtCqobscYw6avJNXADrx6QwHspKIiTntNWpTdE/i8nhcsw3XcVRgEy2/cGCraB9J
	 SNXhoOeJUm/6Ci5H611eQhvtO78g0odzJNIE+ivLhMLDcXxD1Ty45cmISADYD2pwZu
	 KRpIOwDG2kNgyvYKzOhvO07AAG8jHseuV5Uze/dsvOPJGdKYf2oLsWz6umoiJm7fkY
	 nJvTeVHFps9Cg==
Received: by bkemail.birger-koblitz.de (Postfix, from userid 109)
	id 74B7749B5E; Sun, 29 Nov 2026 07:41:08 +0000 (UTC)
X-Spam-Level: 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1795938066;
	bh=7EhMuWWyEtd9FkuwY0TrrdfIaAsR7yXe42FpvlJ7tys=;
	h=From:Subject:Date:To:Cc:From;
	b=wzLfH7MIOa0RxRcIJg95hq+OPg7Z9NUfMr6IRJXUyEy9HJqkE2oEO1Z5ZSCyMxIs7
	 11Kf/+YdEnCLwTZv3hRmwyIsWbukEWZYI8Qc/QuC9QyoDkbQmiuTLAYyuTHAH0L1EE
	 cFZGhchC2d0Gbacqbu88Mrg4fnIKBVar1bpSbnJbcEKvFw0KBm/PCuJ9GWQBbOGHhJ
	 wj5L/03GDW7l0XEXDhkyHgFjcJTPuftXkAdjrAFNbq/guyeGxkiON2dBq3Y271tRW3
	 BFezN9sjjJfsOTFHZVgJ9cuvlUBHei6gLqaADs5GdTc0ooM/Ino1fWOD5YE170r9us
	 zXE1rAcjGP2AQ==
Received: from AMDDesktop.lan (unknown [IPv6:2a00:6020:47a3:e800:271c:c6c5:9fde:77cb])
	by bkemail.birger-koblitz.de (Postfix) with ESMTPSA id 1944749B50;
	Sun, 29 Nov 2026 07:41:06 +0000 (UTC)
From: Birger Koblitz <mail@birger-koblitz.de>
Subject: [PATCH net-next v2 0/2] net: usb: ax88179: Support NETIF_F_RXFCS
 and NETIF_F_RXALL on AX88179A
Date: Sun, 29 Nov 2026 08:40:56 +0100
Message-Id: <20261129-fcs-v2-0-f60d6b105a15@birger-koblitz.de>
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
X-B4-Tracking: v=1; b=H4sIAAjXC2sC/y3MQQrDIBCF4auEWXeKSmKgq96jZBF1TIYWU1RC2
 uDdK9Ll4398JySKTAlu3QmRdk68hTrUpQO7zmEhZFc3KKG0lEqjtwlnb63p51E7J6E+35E8H01
 5QKCMgY4MUy0rp7zFT+N32fpfGpu0SxQobE+OhByMH+6G40IRn5t5cf5eHcFUSvkB9nzSwqgAA
 AA=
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

 drivers/net/usb/ax88179_lib.c      | 11 ++++++---
 drivers/net/usb/ax88179a_devices.c | 50 +++++++++++++++++++++++++++++++++-----
 2 files changed, 52 insertions(+), 9 deletions(-)
---
base-commit: eb6d6c80d35449c27471b1874f13066c09a8964d
change-id: 20261126-fcs-afccb4a76dd1

Best regards,
-- 
Birger Koblitz <mail@birger-koblitz.de>

