Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603696;
	b=dSvOzOvSsz4vW4oq8zQ7i2XBvbhRn5zZk+haOao7YNMEi1mN0isUZZPC2cnFXtH201Gk
	 sddyBUBEuEfkyFLYTHjZgL3O/+TbqMGtc6iPyG7YyxyhbIumztyUA+y8xvt+C8w1rJsr4
	 cVCAN1/AOj6VUrPiAd/qot6Bb1Cijj6fPF+F42pVUbIGKCDEHW6F/8Q79Bz4TlO0bx6KM
	 ixEbsct5AwrkVHZCP7OARsgPRyA/t5qShQOblUEVA8rb8g670F8mwviyzpcbjRQWi0XOq
	 KlkhQPmJHnej3EdS4r6hlsODulj4gOAzYvCGAxEJ4McV4dVh8ZKeoj+IJ3YFQoY+m/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603696;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=pS1CA0AYOvRkl3u4t5BipB5pLj8Xy7sWoBCZwbOdeWg=;
	b=OWYxRMkg2PR46AaZ0jAryC1G7pqhq0rpRWuffZ1mLr1Eo5bAlTDoc27YR0SoSqLDWBIN
	 UCo1sJj8rpEzWPoWgbC6Z6hLvB60iPKycU4HfBIYP9mQymiRIv119LPo9l0EdejWNFPUe
	 KnoIU89S+CZV05dkEZkHLJD1ygMBypGlWwi9sHmx8dIp70vc/rYep56sW190qn/TjqNKm
	 Y4Jd5hup0VE4BDK+crCvfrTzBLsWqULBddN3TTKtSGYd0A7AU9tWIsQpS6F/IDTs/7EDf
	 jyWrCp513uoXCvlLowitWi0Le7VVdrC4ygRzdYgwxfKko0VZuKJxpp8x+4Q5UlWmlGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J1u59sC1;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13C6E606A32D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 14:21:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13C6E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J1u59sC1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797603695; x=1829139695;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=pS1CA0AYOvRkl3u4t5BipB5pLj8Xy7sWoBCZwbOdeWg=;
  b=J1u59sC1mY0lEBm29boy/BTmvrxY+IFhhLz2LNTHX+5sMoE8qTFpKYII
   RqhvUxT0NHhnsb1Ji0zob+CvjNzNh9d7k+wXH9vogfHNtXTnq+4hNcXTQ
   WBmzxvhjzP+XRAHGs/zg2MQ4TjmvRzT5TfZVM/QKTQqhIfYNHjWxCgGUo
   q5V4IPIalJRhNLvJRtqJsUBjxDSIru3utRLnRD3tquUbYmJ/To3hDhEpQ
   Hw6UokoqKTlKpWUWS1TvSevaazbjmygmeNu8KbG8y93D0rLD2al+DEFAr
   roxYL9kjFeQdT9oaM6I5pwDosi5NjvCte5ovOBjF+srGco8Gb5sr7PQj+
   w==;
X-CSE-ConnectionGUID: hQhmIDLTSRimGTrGiKLDjQ==
X-CSE-MsgGUID: 6NXOeKmdRWeILuXQuqFi7A==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6773108"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6773108"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 06:21:34 -0800
X-CSE-ConnectionGUID: apa9KUoBQ1S1l4D695YUAw==
X-CSE-MsgGUID: 4aCA9LRRQF667RKYcEpZ3g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18767070"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO mnyman-desk.intel.com) ([10.245.244.174])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 06:21:34 -0800
From: Mathias Nyman <mathias.nyman@linux.intel.com>
To: <linux-usb@vger.kernel.org>
Cc: mathias.nyman@linux.intel.com,
	peter.ujfalusi@linux.intel.com
Subject: [PATCH 0/7] xhci: sideband: support xHC controlled audio sideband
Date: Fri, 18 Dec 2026 16:21:14 +0200
Message-ID: <20261218142122.512612-1-mathias.nyman@linux.intel.com>
X-Mailer: git-send-email 2.43.0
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

The existing xHCI sideband API lets a client, typically an audio class
driver, hand USB endpoints over to an offload engine such as an audio DSP.
The sideband user gets the transfer rings and a secondary interrupter, and
drives the endpoints itself. This is the XHCI_SIDEBAND_VENDOR type.

xHCI 1.2 defines a standard Audio Sideband Capability, where the xHC
itself moves the data of an offloaded endpoint to and from the
offload engine (see xHCI section 7.9). An endpoint can be handed over to
the sideband with a Set Extended Property command that includes a unique
resource ID, and the offload engine uses the resource ID, together with
the endpoint properties reported by the xHC, to set up its side of the
data path. An xHC supports a limited set of resource IDs that are used
to offload endpoints.

Get Extended Property commands are used to list the supported extended
capabilities, to get the supported resource ID count, and to get endpoint
properties. Audio sideband is the only existing extended capability
in the xHCI 1.2 specification.

This series adds support for this xHC controlled audio sideband, as the
XHCI_SIDEBAND_AUDIO sideband type:

 - Patch 1 fixes a race in xhci_sideband_add_endpoint(), which looks up
   and assigns the endpoint without the xhci lock while the virt device
   may be freed or reallocated. It adds the sideband_to_ep() helper that
   the later patches use.
 - Patch 2 adds support for the Get and Set Extended Property commands,
   including their trace decoding, and a helper to list the extended
   capabilities the xHC supports.
 - Patch 3 allows registering an XHCI_SIDEBAND_AUDIO sideband on an xHC
   that reports the Audio Sideband Extended Capability.
 - Patch 4 tracks the limited set of xHC resource IDs, and adds
   xhci_sideband_alloc_resource_id() and xhci_sideband_free_resource_id().
 - Patch 5 hands endpoints over to, and back from, the xHC controlled
   sideband with the Set Resource Assignment command.
 - Patch 6 adds xhci_sideband_get_ep_properties(), which returns what an
   offload engine needs to set up the data path for an endpoint.
 - Patch 7 adds xhci_sideband_start_endpoint(), so that a sideband user
   can restart an endpoint stopped with xhci_sideband_stop_endpoint().

A sideband user would use the new API like this:

        sb = xhci_sideband_register(intf, XHCI_SIDEBAND_AUDIO, NULL);
        res_id = xhci_sideband_alloc_resource_id(sb, host_ep, 0, 0);
        xhci_sideband_get_ep_properties(sb, host_ep, &props);
        /* set up the offload engine side using props */
        xhci_sideband_add_endpoint(sb, host_ep);
        ...
        xhci_sideband_remove_endpoint(sb, host_ep);
        xhci_sideband_free_resource_id(sb, res_id);
        xhci_sideband_unregister(sb);

xhci_sideband_unregister() hands back any endpoints still assigned to the
sideband, and frees their resource IDs.

Tested with Intel USB Audio Offload Link (UAOL) on Panther Lake, Wildcat
Lake and Nova Lake. The audio DSP streams offloaded USB audio endpoints
directly through the xHC's audio sideband resources: playback and
capture, explicit feedback endpoints, moving the offload between
devices, unplug while streaming and s2idle.

The audio side is the user of this API. It is under review on the SOF
GitHub tree (https://github.com/thesofproject/linux/pull/6049) and will
be posted to alsa-devel once this series is in, since it depends on it.

The series is based on v7.4-rc7, and depends on the sideband virt device
fixes already in it:
425f5e122911 ("xhci: sideband: avoid use-after-free of stale virt device pointer")
b40b739367e8 ("xhci: sideband: check virt device under xhci lock when stopping endpoints")

Mathias Nyman (6):
  xhci: sideband: check virt device under xhci lock when adding endpoints
  xhci: add initial support for Extended Property commands
  xhci: sideband: support registering xHC controlled audio sideband
  xhci: sideband: reserve and track sideband endpoint use with resource IDs
  xhci: sideband: support xHC controlled audio sideband endpoint handover
  xhci: sideband: add endpoint property query to sideband API

Peter Ujfalusi (1):
  xhci: sideband: add xhci_sideband_start_endpoint()

 drivers/usb/host/xhci-mem.c       |   6 +
 drivers/usb/host/xhci-ring.c      |  50 +++
 drivers/usb/host/xhci-sideband.c  | 647 ++++++++++++++++++++++++++++--
 drivers/usb/host/xhci.c           |  31 ++
 drivers/usb/host/xhci.h           |  82 +++-
 include/linux/usb/xhci-sideband.h |  51 ++-
 6 files changed, 829 insertions(+), 38 deletions(-)

-- 
2.43.0

