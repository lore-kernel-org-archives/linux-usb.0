Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003715;
	b=UGxaeQuRQCp350ua2yGOiL6OVe8Zb3zcxfihGgzaESKyoQOlfpqxqdAV9VUR9Cq6pX0L
	 eohb2vNNaWqAFltpGpZO9cbSl5BJ0SdfQ2y+0GpPlUE0dDGkoNzGoquFrbBJp1QC0b/u1
	 V3Kk2EPamh3ot+h1NEmiLjkBevBOnc11piaXB9x19QbnYDJM13z8lL+dYJyBcC17Mu2UI
	 78aZIOFlIiVwzOaU1uJr9OjMLS1GYA5Ixo4SSgnNv8qf2fedMrwkVsvbyYluzJwo3Y3Be
	 dN9kSCplKVVZ6y07bbTxAnEhQn4sUbgOnYXyibR0KmR4wl6zojuWiluZj7rMZUR6yig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003715;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=acWwmRRpwfc0JKCIZQMhcwjj3/soCuER46uY3VEM8Gw=;
	b=PpLsN1ijndgRe0TWtoDIjJqldzXdGzQsobvc2Xw6k3WsGt/J0kaVTE4vn0Xigy1SppCU
	 ZRO8Dg2FGtxpa1IETVecdAMt6ug3jw7mXfzqbuErmP4ZG+z5acww3huw4zICy+00QqksF
	 K/pstJc/r/osp6LMUR/IwvriNuDHmHyG+qqxrPNfIzrFL7OoYZ7FZIwuDz+ZTDYXAh0td
	 XrbfnV94zN6H4A056f/NuimAwjI+70zHACwpNEj+e3W0YEUs5nCtYdejTwXL/egqEwDTk
	 6p4I/LZwJqzjwLvw7RQl/7w7tuolMYLx1CSjAjW5DZBYhnVTF9PGgy5iP5suC061xIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FvSRbTfX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 041F9606A327;
	Fri, 11 Dec 2026 15:41:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FvSRbTfX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05C131F01562;
	Fri, 11 Dec 2026 15:41:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797003714;
	bh=acWwmRRpwfc0JKCIZQMhcwjj3/soCuER46uY3VEM8Gw=;
	h=Date:From:To:Cc:Subject;
	b=FvSRbTfXhH4YezNApc2Rq1ZVEd7HEh5/hkMDRA2gaPL3WH8pwfBNvMeSIMIcGaHIq
	 11LEUq89Mky8roUTZ77vrTGhyOqaKGUVbVzgbUDQu3Mfq6SiEdwHBeWYe6egSQlB+H
	 S5vE/5rZwk5IEX6N4rzBnq6FyXgAqq7gHMif0zao=
Date: Fri, 11 Dec 2026 16:41:52 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org,
	linux-usb@vger.kernel.org
Subject: [GIT PULL] USB driver fixes for 7.4-rc7
Message-ID: <axwZwB3U7cR7fsnL@kroah.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

The following changes since commit fe6ff8d5d675c01793b9f051d16055dd4aa75244:

  Linux 7.4-rc5 (2026-11-29 14:20:14 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/usb.git tags/usb-7.4-rc7

for you to fetch changes up to 31c91301ab1b102861bc7e7ee422d88fa246b483:

  MAINTAINERS: Move myself to reviewer for Cadence USB3 DRD driver (2026-12-06 11:39:16 +0900)

----------------------------------------------------------------
USB driver fixes for 7.4-rc7

Here are a set of small USB driver and core fixes for 7.4-rc7 that
resolve some reported problems.  Included in here are:
  - xhci driver fixes to handle many reported problems with 7.4-rc
  - new quirk additions
  - typec driver fixes for reported problems
  - cdc-acm driver bugfix
  - gadget driver bugfix
  - other minor bugfixes for reported problems

All of these have been in linux-next for more than a week with no
reported issues.

Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

----------------------------------------------------------------
Aleksei Berezin (1):
      usb: typec: ucsi: acpi: Add quirk for ASUS ROG Zephyrus Duo 16 GX650PI

Alex Kononov (1):
      usb: xhci: Demote isoch buffer overrun message to debug level

Bram van den Heuvel (1):
      USB: quirks: add NO_LPM for Kingston DataTraveler Duo

Chien Kun Niu (1):
      xhci: Give back URB under lock in xhci_urb_dequeue()

Cunhao Lu (1):
      usb: core: hcd: Skip PHY rollback on failed autoresume

Daniel Quolke (1):
      USB: core: Add RESET_RESUME quirk for Keychron Ultra-Link 8K receiver

Danny Zimmer (1):
      USB: quirks: add DEVICE_QUALIFIER quirk for Mobapad C2 Lite gamepad

David Pieters (1):
      USB: quirks: add USB_QUIRK_NO_LPM for ELECOM DEFT Pro TrackBall

Heikki Krogerus (1):
      MAINTAINERS: Add entry for the TI USB PD controller driver

Jon Hunter (1):
      usb: xhci: tegra: Fix missing semi-colon

Joonhoe Kim (1):
      usb: typec: ucsi: Leave the mux to the altmode driver for alt mode partners

Josef Bacik (1):
      usb: gadget: uvc: fix oops on a premature STREAMON

Lennard Kittner (1):
      usb: core: Add quirk for HyperX Cloud III S Wireless dongle

Lyude Paul (1):
      usb: core: Add quirk for Gigabyte Aorus Waterforce X II AIO coolers

Mathias Nyman (6):
      xhci: check for halted host before accessing virt devices in xhci_check_args()
      xhci: Fix reporting incorrect supported speeds in roothub BOS descriptor
      xhci: sideband: avoid use-after-free of stale virt device pointer
      xhci: sideband: check virt device under xhci lock when stopping endpoints
      xhci: fix use-after-free for errors mid TD on empty halted rings
      xhci: fix NULL pointer dereference of rhub_port in xhci_urb_enqueue()

Mehmet Ilhan Bayoglu (1):
      usb: quirks: add WINDOWS_CONFIG_REQ_SIZE for Razer BlackShark V3

Michal Pecio (2):
      usb: xhci: Fix ep0 maxpacket update on enabled slots
      usb: hcd: Cancel BH giveback works on removal

Peter Chen (2):
      MAINTAINERS: Make Xu Yang the ChipIdea USB maintainer
      MAINTAINERS: Move myself to reviewer for Cadence USB3 DRD driver

Petr Kracík (1):
      usb: cdc-acm: Restore CAP_BRK functionality to CH9102

Shiva kumar Martalu Gachanti (1):
      usb: core: quirks: add quirks for Kinesis Advantage keyboard and hub

Weihong Guan (1):
      USB: cdc-acm: Add MISSING_CAP_BRK quirk for the CH347F

Weiqin Zhu (1):
      usb: core: quirks: Skip device qualifier for BEITONG BTP-PG01A

 MAINTAINERS                             |  22 ++---
 drivers/usb/class/cdc-acm.c             |   6 +-
 drivers/usb/core/hcd.c                  |  17 ++--
 drivers/usb/core/quirks.c               |  40 +++++++++
 drivers/usb/gadget/function/uvc_video.c |   4 +
 drivers/usb/host/xhci-hub.c             |  15 +++-
 drivers/usb/host/xhci-ring.c            |   7 +-
 drivers/usb/host/xhci-sideband.c        | 151 +++++++++++++++++++++++---------
 drivers/usb/host/xhci-tegra.c           |   2 +-
 drivers/usb/host/xhci.c                 |  87 ++++++------------
 drivers/usb/host/xhci.h                 |   2 -
 drivers/usb/typec/ucsi/ucsi.c           |   3 +-
 drivers/usb/typec/ucsi/ucsi_acpi.c      |   7 ++
 include/linux/usb/xhci-sideband.h       |   4 +-
 14 files changed, 231 insertions(+), 136 deletions(-)
