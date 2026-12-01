Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154130;
	b=rNiM9vj6XWigSUcjmSomRn73SqqbrCPl4XiJSAik6ByJYw2w4DEHucz6+1lmzmtHhWlF
	 AB/Q27iBhjq52/ZOjCb8IUMkq9R34XPWUleAfH3hRRVus/LWr/f9PadVGVNpdoI22jQk/
	 DQDXbkFIArUmP3CwMMHbIe9WMEts1M2ONsyaA4sn7l/1WsbkXZgWLJDPn9b52JgRcpjBc
	 mPP3lEwJgT30bK3qsSCVDCwCbjLjhwHpi2Ovp85zPe8pLhtWH+/VDUUqx4qUDmMKMbMNR
	 /qB7r/z7zhvU17Uz9e2e/cHxGmjUIchpvlkvRD+5tQ5dS10PwM9Y5CDEHuCwIeHHvqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154130;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dt2yrtSb+/MEVrK//gFeqOe851YeNw6L27hyRckyEvc=;
	b=qK+ykqSimJYX/l/UzraNAkdvWMbcfP6vMELWXjXL/iX+0nEQYNbzquxfrNzvyboXLs/3
	 IipezDQgzPZdPxAN8f2F4ZsLuUQw4GQ6IUxR+pQpC5voVzB0mEKTb0Y0hhNIUjqQU+/QY
	 EawyXdXpxKyb/6jYknIvVHHQFjxRY46OQcINxlO16NlhPuUNAZSZuMmlB/PCUZzh0xBms
	 19RvexvUg/QBKdQn71NUMmN1cLxBfTqVR0oCEaIL/V2zbhZaVqRDy6WTpgwET7VNqFixz
	 si8tVaFbxOW1RQVVRC1uQexMqGdAfBZ9epXVwzAgKXEDdqrAoG3RAf64bhVR8lEp4+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eD7Iw3vE;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9967606A33C
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 19:42:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9967606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eD7Iw3vE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796154129; x=1827690129;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=dt2yrtSb+/MEVrK//gFeqOe851YeNw6L27hyRckyEvc=;
  b=eD7Iw3vE40F8sUtY0tbNpi9J/MfPcmBa3leo4MKvzfM3r1QotqGbGsuc
   38pU1IRLgDqUfu6DffcU1UlGPTctIbYfFcd7aRgwLRcDM+PktmMO2897Y
   NKutw93WoxEpfY4Br+4nnpVDJ0eIXz41noE31s7rjp/d7KeEcK/8ilDVk
   7dBZa18p3cYh4ISYAnpVyI9zQPtd3RgIrcKmqpeLTduYKauQbIA1zfwPT
   r5GKLa8EL4PrWwfAbFWJHiXBRRv48m6usYyV+PwiZU7RuOvnHM3lDZCNy
   PymtCRW5qRQu1lhoE3N4MgAMv/7GDJQ315dVh8HHXrvgwtcuqW0oNrWFi
   g==;
X-CSE-ConnectionGUID: Tr/Oy0a0Qi6hIA4R9HN5+w==
X-CSE-MsgGUID: cPodAq/sR5aPhtAOzDk+Wg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5049047"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5049047"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 11:42:08 -0800
X-CSE-ConnectionGUID: gt6aUKziRCKcn0Ni22wHAg==
X-CSE-MsgGUID: rEeLBwcuSTCpwWcL60dLJQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="13818659"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa001.fm.intel.com with ESMTP; 01 Dec 2026 11:42:07 -0800
Received: by black.igk.intel.com (Postfix, from userid 1058)
	id 221849E; Tue, 01 Dec 2026 20:42:06 +0100 (CET)
From: Niklas Neronin <niklas.neronin@linux.intel.com>
To: mathias.nyman@linux.intel.com
Cc: linux-usb@vger.kernel.org,
	Niklas Neronin <niklas.neronin@linux.intel.com>
Subject: [PATCH 5/7] usb: xhci: clear EP_GETTING_NO_STREAMS when freeing streams fails
Date: Tue,  1 Dec 2026 20:41:32 +0100
Message-ID: <20261201194134.265480-6-niklas.neronin@linux.intel.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261201194134.265480-1-niklas.neronin@linux.intel.com>
References: <20261201194134.265480-1-niklas.neronin@linux.intel.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

xhci_free_streams() sets EP_GETTING_NO_STREAMS on each endpoint before
issuing the Configure Endpoint command that removes the streams. The
flag is only cleared on success. If the command fails, either because
it can't be queued or because the xHC rejects it, the function returns
with the flag still set.

xhci_urb_enqueue() rejects URBs for endpoints that have
EP_GETTING_NO_STREAMS set, so after a failed free_streams call the
endpoint can't be used until the device is reconfigured or reset.

Clear EP_GETTING_NO_STREAMS on the error path. The streams rings and
EP_HAS_STREAMS are left untouched, so the endpoint stays in its
previous streams state and the caller can retry.

Signed-off-by: Niklas Neronin <niklas.neronin@linux.intel.com>
---
 drivers/usb/host/xhci.c | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/drivers/usb/host/xhci.c b/drivers/usb/host/xhci.c
index d2ca031cff70..841ef59b83f6 100644
--- a/drivers/usb/host/xhci.c
+++ b/drivers/usb/host/xhci.c
@@ -3754,8 +3754,7 @@ static int xhci_free_streams(struct usb_hcd *hcd, struct usb_device *udev,
 
 		ep_index = xhci_get_endpoint_index(&eps[i]->desc);
 		ep_ctx = xhci_get_ep_ctx(xhci, command->in_ctx, ep_index);
-		xhci->devs[udev->slot_id]->eps[ep_index].ep_state |=
-			EP_GETTING_NO_STREAMS;
+		vdev->eps[ep_index].ep_state |= EP_GETTING_NO_STREAMS;
 
 		xhci_endpoint_copy(xhci, command->in_ctx,
 				vdev->out_ctx, ep_index);
@@ -3771,12 +3770,16 @@ static int xhci_free_streams(struct usb_hcd *hcd, struct usb_device *udev,
 	 * which must succeed.
 	 */
 	ret = xhci_configure_endpoint(xhci, udev, command, true);
-
-	/* xHC rejected the configure endpoint command for some reason, so we
-	 * leave the streams rings intact.
-	 */
-	if (ret < 0)
+	if (ret < 0) {
+		/* Configure Endpoint failed for some reason, so leave the streams rings intact. */
+		spin_lock_irqsave(&xhci->lock, flags);
+		for (i = 0; i < num_eps; i++) {
+			ep_index = xhci_get_endpoint_index(&eps[i]->desc);
+			vdev->eps[ep_index].ep_state &= ~EP_GETTING_NO_STREAMS;
+		}
+		spin_unlock_irqrestore(&xhci->lock, flags);
 		return ret;
+	}
 
 	/*
 	 * dma_free_coherent() called by xhci_free_stream_info() may sleep,
-- 
2.50.1

