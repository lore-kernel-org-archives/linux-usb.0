Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257695;
	b=RTqLKkCp74TA5hD144aQPrEQmd2m2m3py0TOLXIIGyD2A6wSwn8NlZxGpRC9VLCkBIcF
	 DXNYMA/+dKvo14COWDN+wIK8NzBRo0Tvndso0ptmI/VPr09/FrPswob4YtBFM+0H/JkBJ
	 6+JWEIVV30c4RRQLOMA36U47FgqFQzO2LS9LLTaEksSBsOnoz1A0TzopBJNi/0RuEJ4XL
	 C+ufVdPiI8bt3UkQeM6OGkR1S3WCqpTeu044tjsFka/tWQu4vdBlQcu3houXMEsMdHfOj
	 um0xKz/z0QpOJrEn1NsvghlOG2aYGa4lYFy5YQU4OujDWy5N4RrB2a5XI5uJC55a9dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257695;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=mnoFvE+oWiij5EFk/kT9yuWSRbo6lk225WA1EHokmQY=;
	b=UXh4EB+1cDPoe88UydYcdYtI7+dxbf4ICqqu5hNOgxUgPZsfxoUaJ82QXpu884pmQuAW
	 6RE8dBVOVeAaPx1Be5+QMSuZxomV8W+qOdR6D+notVBFNQ+qrephKm/QgItqbtjolzLZR
	 r4xjyOKDwt63f1Wsrjb1bdotrisfCJzUM8yZ8isK7g1h1ouKtTV8RgNzaUKGE4FqYBVBW
	 qQ593dvT6I33cLqRdWQGkm0R3A+kL0DwWWnlDvPMX2vYMlQn0p/Lc13gO7wfFWMqx6RoH
	 0bpBkcfhksINLz/VMgUoZPAuSTFeo8EHHI58CliPf/tGNB2wnyUH1w8FUoH+BrUY/Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fXrbBQfH;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0DF8606A31D
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 14:14:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0DF8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fXrbBQfH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797257695; x=1828793695;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=uyZW7QYgofLSBUSS/s34TbqZ3tTh5nrk6XmjgWr3bMw=;
  b=fXrbBQfHip7g9qYKJOYYuFoF7nL+GiU6avE9dUu8swArAF76G1DLC2Ri
   HV/hf6nInrHlgyZOZ646YxBJxMUzzeNypYMUXp/qn/vUO+/ZiioxaHIE2
   XYe1egXaRSNzHskXGuaKPl2TcnD1qy4UwCfhj0tpSvV7Wt686MWlzQdgH
   Wigw1PAfjVNCfYe68rHrm/dfVpVDsT3U7ufSXD1sFLKi92N4Nfd9fsR6+
   rm8W5e8PN609C514N/p4XZXMIii4+DMQ4sXarMyoVKcrBdcRByHYPFGUs
   yEz+WUDLUiEgX8SkD1i9p/yQ16ZSSoWz2pPlB7lRUemvLNaCk/B67H/GZ
   g==;
X-CSE-ConnectionGUID: dgiB5b7LTBKtxj+pKDJnQg==
X-CSE-MsgGUID: rmx2BPPJTdWpfpoOFA5aDg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="1038894"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="1038894"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 06:14:54 -0800
X-CSE-ConnectionGUID: BwBXhltqRMiqcWQMX/mb0w==
X-CSE-MsgGUID: dQ3peBkLT7ehYkEHnhH+5w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16678394"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa002.jf.intel.com with ESMTP; 14 Dec 2026 06:14:52 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id 380839B; Mon, 14 Dec 2026 15:14:51 +0100 (CET)
Date: Mon, 14 Dec 2026 15:14:51 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: Mohammad Rahimi <rahimi.mhmmd@gmail.com>
Cc: westeri@kernel.org, andreas.noever@gmail.com, YehezkelShB@gmail.com,
	gregkh@linuxfoundation.org, rajmohan.mani@intel.com,
	linux-usb@vger.kernel.org
Subject: Re: [PATCH] thunderbolt: Do not enable TMU on routers that do not
 support time sync
Message-ID: <20261214141451.GQ210128@black.igk.intel.com>
References: <20261214132218.395891-1-rahimi.mhmmd@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261214132218.395891-1-rahimi.mhmmd@gmail.com>

Hi,

On Mon, Dec 14, 2026 at 09:22:18PM +0800, Mohammad Rahimi wrote:
> A router that does not support the Time Synchronization Protocol sets
> the TSNS bit in its TMU Router Configuration Capability (TMU_RTR_CS_0).
> According to chapter 7 of the USB4 specification, the connection
> manager shall not enable TMU on the downstream facing port connected to
> the upstream facing port of such a router.
> 
> The driver never checks this bit, so tb_enable_tmu() always enables TMU
> on the link to the router, falling back to bi-directional HiFi mode if
> nothing else is possible, and also posts the time to the router.
> 
> Fix this by reading TSNS in tmu_mode_init(). If it is set, keep the TMU
> mode off and remember that the router does not support time sync in
> sw->tmu.supported. tb_switch_tmu_configure() then refuses any mode other
> than off, tb_switch_tmu_enable() does nothing, and tb_enable_tmu() skips
> the router without warning.

That's right but what router has this limitation? So far all of them that
I'm aware of have been supporting TMU. Or you just looked at the code and
the spec and found out this is missing? How did you test this?
