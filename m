Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.97.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268291;
	b=MlojJDRihZxVxrQDfSnXaJb9DKT4nx2ZLgFaxO0T5pMTJX/l7OQ1NMPbSQN2/t+32VKx
	 ZC0iWOoy8PzruXdosCq1apD2yyeLsVxpJCkMUk8lyCJ4lq0zf0Vdi8JX8dE3Ey2P2n8iD
	 8p/SVqApaIG/315Amsv/ijJxjFiiKswCwys6uN076HvkKLYaT/3VDuiFIGDPvq8P2V5em
	 rssA2vkpSqQeIyy5h2v2w+o3M4Kq54dkC3BtHkX40ne5HePzf+YCEAyLiV2yZiEcLsewO
	 M6FbvT4mlta53uobEKCYe3s3Do75EJ2Fog9P4NyVptLTbk7nteyo99dc4wp9UH6RmTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268291;
	h=DMARC-Filter:DKIM-Signature:Received:X-Spam-Checker-Version:
	 X-Spam-Level:X-Spam-Status:DKIM-Signature:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=/xExrdzdAGQx3FW63ivZP8+Sf7GH5bpSCsXa1UQnpr0=;
	b=tfhYczHNjq/XycE3Vzvc3jUedubnYWz8l2zMYDmADD8h0jVC3rdq1uVfmZGri4VAJGWC
	 mnRWyM1wDV0cMG6QF49UukJdkOuSsiX3rQ9x98w5uQuuBOY2L0MasyLhmsMWv5O1/kNhD
	 uonarUowtDNt6BA0/GZAlA8KbpbTcJOL7ZWFQapbSW8oRzmlCJhsk9mjSaocvgZdNcDoJ
	 tGs1CM2urV7jKivsrYvBvCKwLrDUlA8s3IisIJ9OMdQkaB08FlyMPRCFs354AtGpogLH/
	 ChaYU675BI2g0pfHUThHHpXyCpd0znXeTqnnJb08FY7nYAcoACj30K+e1pyXngMEKsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=birger-koblitz.de;
	spf=pass smtp.mailfrom=birger-koblitz.de;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=UjKD+ZK3;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=zTQZjesU;
	arc=none smtp.remote-ip=23.88.97.239
Received: from bkemail.birger-koblitz.de (bkemail.birger-koblitz.de [23.88.97.239])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DED6606A31D;
	Mon, 14 Dec 2026 17:11:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DED6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=UjKD+ZK3;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=zTQZjesU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1797268289;
	bh=O4WDRSuM+sJvdFtLUtXiBVoHwd+7rSH1CUxpFvjCwFU=;
	h=From:Subject:Date:To:Cc:From;
	b=UjKD+ZK3OPjXQIi7cgCMN+Ky3FFLwqXFoGZIrsBo1N6TBFYKNQ+AIqr/Uvylll1T7
	 qZ4ZQklVvUxUq/yFfVnfawdc7dEnnyqCMFU8xMH61ZtFX2CbOPe+5cwubRiKe32aVy
	 87w7txISv9v0noeS5MARV21wyrjUaHaDXQzPV2ezFAlSwcTjeBn0h727DETqJXlZ7N
	 l/Cjn6mcYa0fqgj3Tln1AzMouu9wLO+RYIulTq9g9LPEa5u7TRL+IEWg1r0qUXzJ+b
	 BnAhiqKh6RktNNs9BmYUcOJ8UBRE0SKXqoG4c5NLTIEdnG7tEbzatHghafNvvN3U5N
	 k6XQEDyVr6ozg==
Received: by bkemail.birger-koblitz.de (Postfix, from userid 109)
	id 7A5D94A179; Mon, 14 Dec 2026 17:11:29 +0000 (UTC)
X-Spam-Level: 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1797268288;
	bh=O4WDRSuM+sJvdFtLUtXiBVoHwd+7rSH1CUxpFvjCwFU=;
	h=From:Subject:Date:To:Cc:From;
	b=zTQZjesUgbuGcbV37FWMj5AyWcD3gfHNJur0BeBbzyhLKGYOBFRw9j5EYyrjh0QWS
	 H7hSWJY0DId1XpkTCLnXrWO1HwT74aeA2Fnb+xOp4CLkM2Z7nNMJSr2R8MIgtQGtB2
	 Dx9wnmdz7x4Vg/GnK75SIoUkZSynAAP0gbxsDWophWhIpzHzKreuE7lLq0aCVNjkEY
	 Wj1ORiY612M3AexXInS4twmHqyI9TlXDuoZtyIMJQQY6n9UiDGuKAU/xtpd04TnpVL
	 NMrTTcvsh1kvNZYhBBdjG9W2oOyuk4vQVOxPEWKHD/TZvoJ3tpxMr7T8UPGoBbZobt
	 D9gSLdJ28eoFA==
Received: from AMDDesktop.lan (unknown [IPv6:2a00:6020:47a3:e800:271c:c6c5:9fde:77cb])
	by bkemail.birger-koblitz.de (Postfix) with ESMTPSA id F29274A179;
	Mon, 14 Dec 2026 17:11:27 +0000 (UTC)
From: Birger Koblitz <mail@birger-koblitz.de>
Subject: [PATCH net-next v3 0/3] net: usb: ax88179: Add support for PTP
Date: Mon, 14 Dec 2026 18:08:47 +0100
Message-Id: <20261214-ptp-v3-0-6c4e3f343c31@birger-koblitz.de>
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
X-B4-Tracking: v=1; b=H4sIAJ8iIGsC/22Myw7CIBBFf6VhLQamL3TlfxgXhU7biYY2QEi16
 b9LcGFMXN6ce87GPDpCz87FxhxG8jTbNMpDwczU2RE59WkzENBICSe+hIXXxkDTCiVgqFl6Lg4
 HWnPlyiwGbnEN7JbIRD7M7pnzUWb+U4qSC65kpUwlQGM3XDS5ER2/z/pB4XXsMXcifF0QzceF5
 IIWraqxNALlP3ff9zdN1vU15AAAAA==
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
Changes in v3:
- Fix sparse warnings in tx_fixup()
- Use spinlock to protect ptp_info_buf
- Lock tx_skbs.lock between consumer and producers
- Remove duplicate ptp_read_ts() in resume, only call when link is up
- Increase jiffies tiemout of TX-skbs from 10ms to 20ms for 100Hz systems
- Check length of urb before reading PTP timestamps, clear ep4_buf before
  submitting URB and allocate it via kzalloc.
- Re-enable NETIF_F_SG and NETIF_F_TSO if ptp-clock fails on AX88179A,
  unregister that clock on tear-down
- Fix use of __packed bits ptp_info_279/ptp_info_179a on big-endian
  machines
- Fix 32-bit writes on big-endian devices
- Link to v2: https://lore.kernel.org/r/20261206-ptp-v2-0-2b0785e3c0e1@birger-koblitz.de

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
 drivers/net/usb/ax88179a_devices.c | 173 ++++++-
 drivers/net/usb/ax88179a_ptp.c     | 903 +++++++++++++++++++++++++++++++++++++
 drivers/net/usb/ax88179a_ptp.h     | 242 ++++++++++
 7 files changed, 1336 insertions(+), 15 deletions(-)
---
base-commit: eb6d6c80d35449c27471b1874f13066c09a8964d
change-id: 20261129-ptp-5cc2670802f5

Best regards,
-- 
Birger Koblitz <mail@birger-koblitz.de>

