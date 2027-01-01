Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.238.129.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798800430;
	b=jfs5ideJrwFPatte4RquRhTdBjarXNPh/+M1YmVJviD6E3MNwOmMGdpUuuSzbClxp6+w
	 4dyZuJ+E20DOC1KagFuiIGj/H71M2vJz/aRIW5BmJvdp2vR9c0jIF0JLQbnJ0BTO4J0Z+
	 FPT2lXp8tHQAHlYs4527Q1fn6r4twnq5TQKEf5z7as4ZUP56zI69hA49jFQo8s77DYZA8
	 RcTfN4ME1RtpnFy9SKE4SuqCiT80zIR4iTwP+Q8l5/zeQkchmfbjK2A04U0OUiKMOLXO5
	 3bqcTMyLRXbg8rvl9dSUTab18Ldmgt2QIBpkz5CwoZf79yVury7PCCV9l435VFkrHgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798800430;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A0QSpTJD/vqXBGqAUScwvY9u6vg90SquZG7szLgqYdA=;
	b=phX5OnTvXI0klGM+oOLVSvAU6Kau0FknC6pxzQaQkXjwP2Zbj0l9AK1tRaDa8QUj8vDN
	 w8VOCnEjx0ESD6o1HZiFD68KyRL2r6/cOQF5M6cjppXyzm9cfHLHJN7wtqRRzEm2zIZrM
	 duz+mCYdrOmEQ76QfTsrMSFgrU19KknPshX0BbpchPPQtSAWf4lV3I7LG59BPBCFMpNzL
	 sYanVMSiToTVTVIcazK2e9C/mA01Ho6peCX830G58afi+NH4L1apaInpEEIgstqjkTrXZ
	 sxHZD1sse6KwZpaol6jeTFVfVOBXlKWh8kBg0pwvKClSl1dbrt47xNzevUUFMqUx4YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schinagl.nl;
	spf=pass smtp.mailfrom=schinagl.nl;
	dkim=fail reason="signature verification failed" header.d=schinagl.nl header.i=@schinagl.nl header.a=rsa-sha256 header.s=mail-9296dc5e header.b=Cvwfy7J3;
	arc=none smtp.remote-ip=185.238.129.13
Received: from 7of9.schinagl.nl (7of9.schinagl.nl [185.238.129.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F17B8606A31F;
	Fri,  1 Jan 2027 10:47:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F17B8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=schinagl.nl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=schinagl.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=schinagl.nl header.i=@schinagl.nl header.a=rsa-sha256 header.s=mail-9296dc5e header.b=Cvwfy7J3
Received: from localhost (7of9.are-b.org [127.0.0.1])
	by 7of9.schinagl.nl (Postfix) with ESMTP id 9370B22E1ACA;
	Fri,  1 Jan 2027 11:47:06 +0100 (CET)
X-Virus-Scanned: amavisd-new at schinagl.nl
Received: from 7of9.schinagl.nl ([127.0.0.1])
	by localhost (7of9.schinagl.nl [127.0.0.1]) (amavisd-new, port 10026)
	with LMTP id dQ9UXEZNj3yo; Fri,  1 Jan 2027 11:47:05 +0100 (CET)
Received: from dovecot.schinagl.nl (riley.are-b.org [10.2.12.48])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(Client CN "dovecot.schinagl.nl", Issuer "dovecot.schinagl.nl" (not verified))
	by 7of9.schinagl.nl (Postfix) with ESMTPSA id 4C14B22E1AC7;
	Fri,  1 Jan 2027 11:47:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=schinagl.nl; s=mail-9296dc5e;
	t=1798800425;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=LpBBQl+XHi7emptWZSE3Ksx7s3K9vFIb8jDNQO5U/vM=;
	b=Cvwfy7J3PGhAWa8XjeC3TzaPdCHKvBDGmoOToeZalGjHbFMOBY3oAth8UKrJS/+wp5QhY2
	tYkoZYT4iFpqP3CkBFBxe73EWrgCJsIlSjCoe9r4fFrivzrSf1sTqC7RxY6QzEeMvU5E+T
	ErGRFRSW9lafdTwmiWKz/vg9vbojT55kxNrYqckqsTjYlhbH9gQQq5a3atUtE+QR6v33Zu
	Z/Exx96TsVGxPS1LOrwiNMvuvtZPgim5ItEKiGI3QxdyrHzo17Ja2dIarq3g55w07B0bGG
	Yrd1VLkQObl3Z9tL0Fkj0z1/9+aQ0gwk+uVwYkzIYWQ8ltCCe18KZTdtVGs/vw==
From: Oliver Schinagl <oliver+list@schinagl.nl>
To: Mathias Nyman <mathias.nyman@intel.com>,
	Alan Stern <stern@rowland.harvard.edu>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: oliver@schinagl.nl,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/2] usb: xhci-pci: Power off Apple SD card reader across system sleep
Date: Fri,  1 Jan 2027 11:46:57 +0100
Message-ID: <cover.1798759649.git.oliver@schinagl.nl>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

From: Olliver Schinagl <oliver@schinagl.nl>

The internal USB3 SD card reader of Broadwell-era MacBooks does not
survive system sleep. The firmware only powers it off from _PS3 on its
non-Darwin path, which Linux never takes. Patch 2 powers it off and on
through the firmware's own SPWR method.

To do that only for system sleep, and not for runtime suspend or
hibernation freeze, xhci_pci_suspend() needs to know which transition
it is in. Patch 1 passes the pm_message_t to pci_suspend(), as
pci_resume() already gets it. No functional change for the other host
controller drivers.

Changes in v3:
- New patch 1, passing the PM message to pci_suspend().
- Only power the reader off for PM_EVENT_SUSPEND, instead of looking at
  runtime_status. This fixes the build with CONFIG_PM=3Dn, reported by
  the kernel test robot, and leaves the reader powered during
  hibernation freeze.
- Clear wake on disconnect before xhci_suspend(), while the controller
  is still accessible, and read back the write.
- Make apple_sdcard_off a separate bool, cleared only when set.
- Link to v2: https://lore.kernel.org/linux-usb/20261230115558.28863-1-ol=
iver+list@schinagl.nl/

Changes in v2:
- Power the reader off for every system sleep transition except runtime
  suspend, instead of checking pm_suspend_in_progress(), which could
  race with a runtime suspend.
- Only power the reader back on if it was powered off, except on
  hibernation restore, where it is always power cycled.
- Wait 50 ms between power off and on when power cycling.
- Clear wake on disconnect on built-in USB3 ports before powering the
  reader off, so it does not wake the system.
- Link to v1: https://lore.kernel.org/linux-usb/20261219202346.20176-1-ol=
iver+list@schinagl.nl/

If there's anything else that needs doing, please keep me in CC as I
don't follow the mailing lists.

Olliver

Oliver Schinagl (2):
  usb: hcd-pci: Pass the PM message to pci_suspend
  usb: xhci-pci: Power off Apple SD card reader across system sleep

 drivers/usb/core/hcd-pci.c  |  2 +-
 drivers/usb/host/ehci-pci.c | 10 +++-
 drivers/usb/host/ohci-pci.c |  8 +++-
 drivers/usb/host/uhci-pci.c |  3 +-
 drivers/usb/host/xhci-pci.c | 92 ++++++++++++++++++++++++++++++++++++-
 drivers/usb/host/xhci.h     |  3 ++
 include/linux/usb/hcd.h     |  3 +-
 7 files changed, 114 insertions(+), 7 deletions(-)


base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
--
2.98.0

