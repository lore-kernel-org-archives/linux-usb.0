Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044408;
	b=lyYcjUJuNFke/sgG3kWQdRuA4fWtTazPbpnPfXTvIjA5VDJWOgHWLN19I8wncAZ03cJH
	 4kOuEGThlZsFJDuuRBlF9UbfMuO2O/rBR1o0pon+KHQv7pnjwgLIr0FRcoRbUw6dp9bpT
	 mJO8UBk25f8O531FaGkLaj5gcKGt8lst5ZjsPfD7ZUXa/qIecBLkh9UoN1CfWAxOvpNvZ
	 1Jiff5P76wHVhrDyKl84XbsnHa55IfaP8cc41FYPBKSNgGiUhAQ0oZ6F77+1XCfl7KLp3
	 Ob6KqtRDoGLradtZ00jnMUWZpEX+i+O08YPEZQE9kTpuV2bfaj5xiAxHsm+nOinzkqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044408;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=kpRfwi/OLlisQ8AVlQNlkEyqz4jJyoQ95GjuBJeCEeE=;
	b=JqxJpHs128We6DN5cd+wYCQdBWnIm29tuTVZvkd7964Uib64HQ5Qv2btDX5aD0DhVleI
	 vu93c8qsOK56tnWR+txJVxQnlQD9eLF1VtIMXeeAqjt0AtlgBV/NtwgU5iyoPTg2mS65C
	 6nwZBQLhJ6MaTJwQXviH/z8O5G/K1TvyF1TdWVpSckgZAY4+al4XyAh4NeC5GovrNay3c
	 IvWxVRRF8HdUDOB+4cN3p17hNOd/ZNtu+LsEXF1w6LeGaTDym45hZKseYfYKkzNxZBtVl
	 Nr4HG1AQr2JiW3/EmbUbuoIlMeWgmGUh67kOdJVE2vhJ+a9P4Xy5129xKYNnrsyTHbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Kz081QSx;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21DFB606A329
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 13:13:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21DFB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Kz081QSx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796044408; x=1827580408;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=kpRfwi/OLlisQ8AVlQNlkEyqz4jJyoQ95GjuBJeCEeE=;
  b=Kz081QSxu9QxNTZLVbKBebo+gjwT79IKNy7zcCOHwNmYamLBVNP68JrD
   liPSXEyCAb3Ajm8KwIWSArJgM7bQbesRCBsfarfEu5RiNVCrp+Qj3OkPa
   fuZxt0k2VhEWTBqpYnNm2BcvdD/CrMJhD85VOA1Cf7dEgKJxIHqorQVyU
   LkOVbEJBSfHaZ2CsnYC9vPYX5a7pFkacYw0FOxCl6mBMhbg2xAFAIfjta
   kJX7Ki11DqF1nIU6bmtIaoS+Xp99ULCK3BozFI2GKusTI2Wjn5IAMdhAt
   RFbVfIbuCLES23C6AVLm8v+0ZC84Q3xEkNsJTMv1DRgAfaTTJqlYJIElM
   Q==;
X-CSE-ConnectionGUID: ejA6j1+RRhKEnGXHGhNBrw==
X-CSE-MsgGUID: SuoB35mISQSBckqhUWf+aQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4875581"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4875581"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 05:13:28 -0800
X-CSE-ConnectionGUID: 23gx34bVQoCGnO+xpjt9jg==
X-CSE-MsgGUID: E5ZqP+G8QyuCeUPuEfCpkA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="12929648"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa007.jf.intel.com with ESMTP; 30 Nov 2026 05:13:27 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id 7B76D99; Mon, 30 Nov 2026 14:13:25 +0100 (CET)
Date: Mon, 30 Nov 2026 14:13:25 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: Ilia Snezhkov <iasnezhkov@gmail.com>
Cc: linux-usb@vger.kernel.org
Subject: Re: [PATCH] usb: typec: tcpci_rt1711h: restart DRP toggling on
 Ra/Open in TOGGLING
Message-ID: <aw12dbOO58mgThkm@black.igk.intel.com>
References: <20261126003308.48940-1-iasnezhkov@gmail.com>
 <sashiko-outbox-234503@kernel.org>
 <54727A64-1EE7-4976-B702-74AE116CAE84@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <54727A64-1EE7-4976-B702-74AE116CAE84@gmail.com>

On Thu, Nov 26, 2026 at 02:37:32PM +0800, Ilia Snezhkov wrote:
> Please disregard this v1 patch.
> 
> On further self-review I noticed two defects with restarting DRP toggling directly from rt1711h_irq():
> 1. The unlocked TCPC_ROLE_CTRL read-modify-write across usleep_range(500, 1000) races with TCPM state transitions under port->lock, and an I2C failure after clearing TCPC_ROLE_CTRL_DRP can leave toggling disabled with TCPC_ALERT_CC_STATUS already cleared.
> 2. tcpc_presenting_rd() is dead after verifying TCPC_ROLE_CTRL_DRP is set (and the case TOGGLING check is in _tcpm_cc_change(), not tcpm_cc_change()).
> 
> I will re-evaluate handling this under TCPM serialization before sendin a v2. Apologies for the noise.

Note, Sashiko drops everybody from CC. It's possible that some
maintainers haven't seen your comment.

When you prepare v2, please CC also stable if this really is a fix.

Oh, and no top-posting on the list.

Cheers,

-- 
heikki
