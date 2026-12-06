Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.97.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796538765;
	b=sYCe2jT/TpZVRksz2QYDAVBmdBPDg96xs+Aa6yqCJOqv/tI7wXovVM+9qooHVj3pMOTy
	 1RC9b6jj1ISZ5ULjKJeDSBwQy3A06tarKrK/8sbUYzvjMfjZM4Oy1EoyNEP3yMhOKxFft
	 XT1JcPmSrpjwgJhDWKJv7lI7txi9gQzhQDOZpGR+g/2sv/vY7Y2vavboNFdch1QauwfoU
	 MuRGbTDEXsuP7awKySzSvabv1HZkdx9ZBYOwDYXktl92o449dzR3+NGVOKUeSEEANQFTV
	 EeXi6YwLSUx5i4JB+lTPekHJLaHlTiNMiyqsPrU4Bc9mGMNK1MyZDkv+OsPbVY4kO/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796538765;
	h=DMARC-Filter:DKIM-Signature:Received:X-Spam-Checker-Version:
	 X-Spam-Level:X-Spam-Status:DKIM-Signature:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=vxrZruLj78zTCI1JD6rokfOtv0NjHvCHzDFLPt8Tj/A=;
	b=aYCF2+4uKerIye4q4ecF2czUPV5b0jNw1G95l3YjcDOGyH7eZFWl66iEZDFBvogoHSp0
	 Aq8UBy+cxZxqIbKkbKLnllPmGPTbhb+Y2G7hwTewI+1ABlH2/i8qiQLJYjRptxuXN2eMw
	 5R3bjPe5Yd6eUNZbRYYbEgH3VWEk3liDnrmuu2QQvCFzxC8TdsE97m8iAMnwZGts0sOEx
	 0wyWLFKs9S6y8x8crSMxr0V+3fKwnhV28UosqyxNCVZxHEDj4NO8SKlq5KRShPl+2pMiK
	 Xy3qIiQNx7DYM+9W+bRagUOeEIGWqYvQetVM/uzIweJ5d40yzeyyNf3hv+OrF+0YZzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=birger-koblitz.de;
	spf=pass smtp.mailfrom=birger-koblitz.de;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=z36YixV9;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=Dvc902hi;
	arc=none smtp.remote-ip=23.88.97.239
Received: from bkemail.birger-koblitz.de (bkemail.birger-koblitz.de [23.88.97.239])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD5CD606A321;
	Sun,  6 Dec 2026 06:32:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD5CD606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=z36YixV9;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=Dvc902hi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1796538762;
	bh=YIP9OSRK9JagNnjfVjQZgDeFrvHtFKRNJw0wIGE1/Vg=;
	h=From:Subject:Date:To:Cc:From;
	b=z36YixV9KXTqA/Tjt2q6RoGDgZJGJe4gEIl1bHMtzL2lZl8VPt0lAkLlhH1vTUXEP
	 XJjXUR5khWSkYdvJkueokRjuwQZLOyaNq0zTU3xRSenfId8TdevfesZSoNmnuxGILi
	 0BEpdynmhi7YAspTo6D9xcfxSrXdqi2owcyKvDRppPGhxvhX47N24ettd8JmLnh30/
	 jn1zdaeVFrVCJ989Xod3dgAd3+AFOeylDA6KjVz35KSSBPv81h3STFcfc1dsvBjvFx
	 aAeTYBVuRGscIVY1u67NPYQept36rAXkmpXuWhJMUTOQxz0rDQUhwkdm2yrtu0GpK+
	 IqhI+heu6Ajuw==
Received: by bkemail.birger-koblitz.de (Postfix, from userid 109)
	id 317034A2CC; Sun,  6 Dec 2026 06:32:42 +0000 (UTC)
X-Spam-Level: 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1796538760;
	bh=YIP9OSRK9JagNnjfVjQZgDeFrvHtFKRNJw0wIGE1/Vg=;
	h=From:Subject:Date:To:Cc:From;
	b=Dvc902hi47rDPWWO165WUbXKAaE95n8Q7jfu4PQs0bvGgzld3cxhDQw2AklQsAjoc
	 +5hRqY2ltV/p/uzx0xZETi1NiDEk+XV8ViTq1UjXafElqiW8USHpLD0aNF4E71W9NE
	 9tZMf2b72vyXEbVyOjWHCyRNF7dTqR+M0/TF30PKtHV/yzsLsW753VYRFeBbdh5Nx6
	 6rIlguWuv2TE+qgKVRMCnveelJAJYywApBvHB5n6IbB3WaXV50V4RGqVRHGGceMXjv
	 mum3ji4BEIZlxH603/6S7vdyzNjfL7Z35kkTg/k5boqQ3Z0BwUXz8vX8/GiyCQbdFR
	 WD2L+qizslZYw==
Received: from AMDDesktop.lan (unknown [IPv6:2a00:6020:47a3:e800:271c:c6c5:9fde:77cb])
	by bkemail.birger-koblitz.de (Postfix) with ESMTPSA id ACBDB4A2BD;
	Sun,  6 Dec 2026 06:32:40 +0000 (UTC)
From: Birger Koblitz <mail@birger-koblitz.de>
Subject: [PATCH net-next v2 0/3] net: usb: ax88179: Add support for PTP
Date: Sun, 06 Dec 2026 07:32:17 +0100
Message-Id: <20261206-ptp-v2-0-2b0785e3c0e1@birger-koblitz.de>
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
X-B4-Tracking: v=1; b=H4sIAHEBFWsC/1WMQQqDMBAAvyJ77pZkUWt78h/Fg8aNLi1RkhBsx
 b83eOtxmGF2COyFAzyKHTwnCbK4DHQpwMy9mxhlzAykqNaa7rjGFStjqL6pRpGtIJerZyvbeXm
 C44iOtwhdNrOEuPjPuU/69H+npFFho8vGlIoG7m07iJ/Y42sZ3hK/15GhO47jBzI8PbKoAAAA
X-Change-ID: 20261129-ptp-5cc2670802f5
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Richard Cochran <richardcochran@gmail.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org, linux-usb@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Birger Koblitz <mail@birger-koblitz.de>, 
 Manuel Ebner <manuelebnerli@mailbox.org>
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
Changes in v2:
- Move all length manipulations of the ptp_info SKB queue with TX
  timestamps into producer context to prevent races, age out stale
  SKBs and cap maximum queue length
- Use index i to access ptp_info buffer instead of reading 0 element
- Fix error paths and resource cleanup in register()/unregister()
  of PTP data structures
- Kill work before suspend and make sure URBs are also killed,
  re-enable work only when link is up
- Use SPEED_* instead of ETHER_LINK_* on AX88179A timing
  calculations
- Fix endian converion of 32 bit writes for the PBUS
- Use BIT_U64 for AX179A_RX_PD_PTP
- Fix off-by-one nanosecond carry in ax88179a_ptp_adjtime()
- Link to v1: https://lore.kernel.org/r/20261129-ptp-v1-0-8148c402beaf@birger-koblitz.de

---
Birger Koblitz (3):
      net: usb: ax88179: Add PTP data structures and definitions
      net: usb: ax88179: Add PTP Implementation
      net: usb: ax88179: Enable PTP

 drivers/net/usb/Kconfig            |   1 +
 drivers/net/usb/Makefile           |   2 +-
 drivers/net/usb/ax88179_lib.c      |  20 +-
 drivers/net/usb/ax88179_lib.h      |  10 +-
 drivers/net/usb/ax88179a_devices.c | 173 +++++++-
 drivers/net/usb/ax88179a_ptp.c     | 883 +++++++++++++++++++++++++++++++++++++
 drivers/net/usb/ax88179a_ptp.h     | 244 ++++++++++
 7 files changed, 1318 insertions(+), 15 deletions(-)
---
base-commit: eb6d6c80d35449c27471b1874f13066c09a8964d
change-id: 20261129-ptp-5cc2670802f5

Best regards,
-- 
Birger Koblitz <mail@birger-koblitz.de>

