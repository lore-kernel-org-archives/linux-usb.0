Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.97.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795944606;
	b=DYUs07WYWACCxlefn2r2dvKYKd+rf9FkTYzgfb1WWUL6JqP/wbFVitA5f2qRboI32r2v
	 FY8oahda9T6YGxfKygKdCTCzEoeRWTuT8FuKOlr+7/+Pg7X7u9ociOYeazM3XIGgAlK3G
	 CJ2NphU6TmWIdEgt5QPWsmoUyeQ7wqZX1/TfOjP9xCcbLlist3wKYS6LBmtA3VJoOxRVk
	 ql+Ke9Eq5pF1pG1RY8gpKBlNLEPcFXmaGcfz5Trl1bfsQ5k5Mf8+W1POCj8Mugm8KsOsg
	 WkkjTMU6LbsuIoDAAUjgUvH17O3hXnUHTyW5ZZTNb5dTa2wgQaeYQNla0swypFGQoWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795944606;
	h=DMARC-Filter:DKIM-Signature:Received:X-Spam-Checker-Version:
	 X-Spam-Level:X-Spam-Status:DKIM-Signature:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=ueNBGPr6oilH6VdPb/tYsQvDIXYgAsgmLcG6DzomVS0=;
	b=jy6klwONT/6VxG/VCG8i7J8YldfFYhHgaa40NmC65xgFq091qYkHZkQ8ZdxdG9RFsXwj
	 8fD/irI9lk2hyLPMrzw1DlW5ysLiClLLL1rd49hIBJYQvq3bjdGMl31OAXt6z93gp+HjD
	 Uk9o8SWSP0wGNJ5ZuLX/YCzIV/VvckuvRlCvi1eVFv2m3bQhBxbBuqBPcL5NvyQmGiBGv
	 14KyHNCvG9oRyvWJ2G+jRvRCGhwqo5kWq074TL1iZ+W76jW3r2S/l5QLMZ1XtPD896h9O
	 JHJ2P1heZJOGnL28dBmML/BmAGESqSIg6KEkvueCRs4LWUG6LAVy2bsX6rReil/FWrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=birger-koblitz.de;
	spf=pass smtp.mailfrom=birger-koblitz.de;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b="tfpss1J/";
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=GSfYtKj5;
	arc=none smtp.remote-ip=23.88.97.239
Received: from bkemail.birger-koblitz.de (bkemail.birger-koblitz.de [23.88.97.239])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8F57606A31C;
	Sun, 29 Nov 2026 09:30:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8F57606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=tfpss1J/;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=GSfYtKj5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1795944604;
	bh=Q2kLc/udRkOuzIwVl1s+HSwRCpVTvs/+AMbGtIWDpVk=;
	h=From:Subject:Date:To:Cc:From;
	b=tfpss1J/6B9lQGdAjJVUiJz886BhFdSegCp8Zh1ACQTJpCsPwVdiXj5kBe3bOws1a
	 YfYk2GXn3AMHj7D8YX6Kto7/G5tv49arVKLCNWpw1wrSh8jhjo/q6B9chSgsmGG7Yt
	 XYGw3L/aXFUgfPzZ2kYdpeShKKJ44aA4/9ty9W72skvHcdKlGdF/9K/Q7MaLlvrUMu
	 ZPKn4QKSpZlWTnrPX+Y5dyhecNHK/lYGM1HOxUTz6Fa9C7hXynkJZuuLBuTVYtq3a7
	 kUYQCRyx3lMNRBsVW/yBZwp2GbmZOrXT3ycwH10Z41nGcruOaog9tgJUoCW4ko5Zd4
	 jabZ2a7sIWLLQ==
Received: by bkemail.birger-koblitz.de (Postfix, from userid 109)
	id 066E449B5E; Sun, 29 Nov 2026 09:30:04 +0000 (UTC)
X-Spam-Level: 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1795944603;
	bh=Q2kLc/udRkOuzIwVl1s+HSwRCpVTvs/+AMbGtIWDpVk=;
	h=From:Subject:Date:To:Cc:From;
	b=GSfYtKj5Ak6rpLSjq5pAUW1RaiHrRsw55hc9V3AD4ZAzlWf75nc1Al6MpPo+TNF/G
	 69Mjiw43FTzCbNCHUj0iLtYOZyvqmsNfXXsUZqRSvWd8kg6GEh1wzlFBxHPgf1LX3L
	 7/jn9K0vNpswR6tWUTPQttqTD7IefZm5MZTBn/iT7AjlV7DUWYvb7nUSjc8BqBjsGz
	 9BYL2OfrzLMbp73LzjqeAPEipGah9hFXd4vRVtH3NNEcEa7AbuJKWU8gZceSAk0yEg
	 Xz+XYBwy3c3NbeT7l0vA45Yv3MRJTxf9804jwLTGN7K9k34PRIWSFR7i4oWn4+r74F
	 Di5EwocZSIXfA==
Received: from AMDDesktop.lan (unknown [IPv6:2a00:6020:47a3:e800:271c:c6c5:9fde:77cb])
	by bkemail.birger-koblitz.de (Postfix) with ESMTPSA id E01FC49B52;
	Sun, 29 Nov 2026 09:30:02 +0000 (UTC)
From: Birger Koblitz <mail@birger-koblitz.de>
Subject: [PATCH net-next 0/3] net: usb: ax88179: Add support for PTP
Date: Sun, 29 Nov 2026 10:29:49 +0100
Message-Id: <20261129-ptp-v1-0-8148c402beaf@birger-koblitz.de>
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
X-B4-Tracking: v=1; b=H4sIAI3wC2sC/x3MTQqAIBBA4avErBN0QPu5SrQIG2s2JiohiHdPW
 n7weBUSRaYE61Ah0suJH9+hxgHsffiLBJ/dgBKNUriIkIPQ1qKZ5CzRaehliOS4/JcNPGXhqWT
 YW/sAGWAKyV8AAAA=
X-Change-ID: 20261129-ptp-5cc2670802f5
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Richard Cochran <richardcochran@gmail.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org, linux-usb@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Birger Koblitz <mail@birger-koblitz.de>
X-Mailer: b4 0.14.2

The latest versions of the AX88179A (AX88179A_HW_EC_VERSION >= 3),
the AX88772D, which shares the same MAC as the AX88179A and merely
has a different 100MBit PHY and all versions of the AX88279 support PTP.

This adds a complete implementation of PTP for these devices. It was
tested on the AX88179A/B, the AX88279 and the AX88772E as a latest
version of the AX88772D. It was cross-verified with an older version
of the AX88179A.

Signed-off-by: Birger Koblitz <mail@birger-koblitz.de>
---
Birger Koblitz (3):
      net: usb: ax88179: Add PTP data structures and definitions
      net: usb: ax88179: Add PTP Implementation
      net: usb: ax88179: Enable PTP

 drivers/net/usb/Kconfig            |   1 +
 drivers/net/usb/Makefile           |   2 +-
 drivers/net/usb/ax88179_lib.c      |  20 +-
 drivers/net/usb/ax88179_lib.h      |  10 +-
 drivers/net/usb/ax88179a_devices.c | 149 ++++++-
 drivers/net/usb/ax88179a_ptp.c     | 845 +++++++++++++++++++++++++++++++++++++
 drivers/net/usb/ax88179a_ptp.h     | 249 +++++++++++
 7 files changed, 1263 insertions(+), 13 deletions(-)
---
base-commit: eb6d6c80d35449c27471b1874f13066c09a8964d
change-id: 20261129-ptp-5cc2670802f5

Best regards,
-- 
Birger Koblitz <mail@birger-koblitz.de>

