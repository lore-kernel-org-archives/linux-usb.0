Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603705;
	b=Eh0Pcx4CVrRPRE6iPKl/O4o78zppREReMfBznJtnVyrfsG1oTdPAOK4GloWf0d1ghESK
	 CQ65zyCMI5BRQypaGyfMS6JFzAL9b3dLHXk7E5ql/AtDMMHtLO+PKfuU7fqw1CfkG6aB4
	 ZC+gXH0w5a1SSks2/gj1g/Phoy7NSzhRqiLPXG/SToxjPgGYI59DLOZgRKBbgnm+8D6+s
	 jr6WtcIplz5zETIjhMlfHY5UbXJEsy0IbiAqCfPif/TDTyCCycSNRBdM+ozEGZayg8RxM
	 9dEmgbS+ijOL7+4WRfnJsrGxRjlbPmdts8VBvOQyp6HBa2CxZihpnndLm9al/WCdlDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603705;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XPGDETYqjT/if4UADcKRmIBusbhUXvbbnZLFQmyiP3Y=;
	b=hXYstTXa2AcfpOzaMiaT8l5kz0JOdepJY2XXdiapXFXlLdiZur2sKV0fd6vp+yYhsSXj
	 311Jm04sdxDUzK9zcAJEVoC+h+39T53IyugWAvQG4uQu+TBQ+MOs50FuNDwCMlKe/2eNO
	 rK5dBJy5NJriMEJaF/nBdC7RmKavXzik6mIcI6EIn/7e8mLuhHmGl268QScNf8E2GAGIX
	 7HUWbMYwOyXhd1xFoSewT1NQEAS0BgQtcrOocztUSS/sPf1jCOfIGgpS99GJuAHPl+KiW
	 LVMVLkqChJ44tZK4WCTGq+gtc0mUHYkbVqBDOS/snNqaOw9d7FtuOrV9ymo1IM41kTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Zp1lNc/8";
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A0FF606A32E
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 14:21:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A0FF606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Zp1lNc/8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797603705; x=1829139705;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=XPGDETYqjT/if4UADcKRmIBusbhUXvbbnZLFQmyiP3Y=;
  b=Zp1lNc/8JsyIAjIQV8CKQjmBRxmF4UpnXLUL4dn/QINCzuazFeduP4ly
   XAOcr1HkYElvaBii5lpZyDEfZk//e+yh/7VEIvcUW/PT+8XpppiGWUgsg
   Emr+SYIlwN6nnx5VK5pC/i/apz4f707jJr8MpQtR2Zbo7vzvS6wVGpmk9
   RChNhwYt9nDwgxyPLyJuoiYTxYk8V4jKpehtxGmmYlrIuTDfrouXFnShj
   tMHDgtGmRCDX5Yf69k1Ou4t1SlfQ84KlE2mIAc8z8O5v2wwqkRhN27tmz
   c3FjoVuRD/QzlwuGkruktLOIP6YZhJCjZ1w/JQTb1v2NNZdYRWBtrvBZ1
   w==;
X-CSE-ConnectionGUID: Ll48Q+EsTC6qU0B1zNRuzA==
X-CSE-MsgGUID: 1NjnRYG2QJS1mgfkRQ/8Iw==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6773127"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6773127"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 06:21:45 -0800
X-CSE-ConnectionGUID: iHgg4vS0R7mSaNpXnZY3ig==
X-CSE-MsgGUID: ppLbPveaSdu3u8Z24IJejQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18767112"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO mnyman-desk.intel.com) ([10.245.244.174])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 06:21:45 -0800
From: Mathias Nyman <mathias.nyman@linux.intel.com>
To: <linux-usb@vger.kernel.org>
Cc: mathias.nyman@linux.intel.com,
	peter.ujfalusi@linux.intel.com
Subject: [PATCH 0/7] xhci: sideband: support xHC controlled audio sideband
Date: Fri, 18 Dec 2026 16:21:22 +0200
Message-ID: <20261218142122.512612-9-mathias.nyman@linux.intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218142122.512612-1-mathias.nyman@linux.intel.com>
References: <20261218142122.512612-1-mathias.nyman@linux.intel.com>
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
data path. xHC controllers support a limited set of resource IDs that
are used to offload endpoints.

Get Extended property commands are used to list the supported extended
capabilities, get the supported resource ID count, and to get endpoint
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

