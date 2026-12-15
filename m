Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332360;
	b=Htz5wXOxt6HjVOPvluZCnnRsBi7ZqOSdCzlO8EGsQdw3ZuE89bWOTGIfpxeGAhJNkEpu
	 /rx0Avt7HtoYuekH1hTZ1CzGeyp6M+B5U2HFAZjNMdWEcnVucw8tt/gWT61fgG9gMMfmm
	 +RUQ8tP4J7xZk98DeDEDSpl0Z0JVqJnP9IsOAjheDYncZSteuzuUr8eT61N4WHPyNhMl/
	 xHYBdsQLoaC6KCXjRR7yOa2hbyO3A660bB7KHxjBDJqn4Og5xbZDAk96bd/YiYR4X6qyk
	 VlYKyvYEqlRB1GSCICSRLRaEHC6E0x7he2Nqe6yJB5g7boXvcYy1qenhHyRF1mBmFzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332360;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=AUy9OMF7ABeeqMznSyQhCjlhkuGqoNFnXxaOFWHwCdg=;
	b=GK1x/gPYaMnJhNJaxZzN29mebZW0TZBX+Itoiu59rwPjUGbhxDf45BU8BHgZu2lDiTME
	 003splCxoHsq3HMaDrgVdHCdMPCJcH4aKjxLE28qsx3NxDcIF9u4zIvUUPmRSkTJ7ciwP
	 mgTgaMeVmBArZDPPtad/8YC+pNX9tpNrFMbOnr95dYk4HhhrmioM5kOiyFHa1eWdkCAkO
	 Ig20jYrPyXrYJiHdYW7/XbYOQPu0D7oFmcinN4iJmlOAstlIYyxz9ZGswL5wTCR6prj/4
	 zRe3oeEX1tomPehGeOzdRrkM2PP2otXQvrUhEX542AgzhrKRuPmN3HDCzDYDn/LVdYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aogtS2Hg;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4F05606A321
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 10:59:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4F05606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aogtS2Hg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797332360; x=1828868360;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=AUy9OMF7ABeeqMznSyQhCjlhkuGqoNFnXxaOFWHwCdg=;
  b=aogtS2Hgy9ww1ZJJcvtPHiOViEwNFcTDL/Ozrne6s38Cp+7aXQsbrFP/
   NBnjtQkD+Clvv1QACf6tLYZzD/tE6MpW5IxNq59Pbzs7sJ8HSva/Ttwky
   kczyxtF7/IZ5LS0LoQd2aMti3kVK3MHUOR3Rdno4vs2afNleZkXCrdxsx
   uuKHp8bSXgI9ERa8EDrNdp7pkKPCHic7Ck8psHFkvYyM77YYX3JTHvl17
   nCWdwGy/YP2gYDuik/3KXwNIwvkWVVZK5ztgFrHMqsUNR+k07rNoqeNHU
   0j8U/Qj0zopAOsUj5jsB2Dqnxn4kBaGBz4M9GXjRstnDtv2JOl2CpcZ8I
   A==;
X-CSE-ConnectionGUID: +UkulhbJSkyrpIGayKMQKw==
X-CSE-MsgGUID: fnpSwLr4Ri+UC8oRFwXMXQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6320338"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6320338"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 02:59:19 -0800
X-CSE-ConnectionGUID: jCuzDHMETC6s8mkyz+By8A==
X-CSE-MsgGUID: j4VXaxMBTlCG1tLRkCGutw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17086813"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa005.fm.intel.com with ESMTP; 15 Dec 2026 02:59:18 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id 613589B; Tue, 15 Dec 2026 11:59:16 +0100 (CET)
Date: Tue, 15 Dec 2026 11:59:16 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: Basavaraj Natikar <Basavaraj.Natikar@amd.com>
Cc: andreas.noever@gmail.com, westeri@kernel.org, YehezkelShB@gmail.com,
	Sanath.S@amd.com, mario.limonciello@amd.com,
	linux-usb@vger.kernel.org
Subject: Re: [PATCH v3 4/5] thunderbolt: Retry DP tunnel creation that was
 skipped while frozen
Message-ID: <20261215105916.GD210128@black.igk.intel.com>
References: <20261215103728.2585571-1-Basavaraj.Natikar@amd.com>
 <20261215103728.2585571-5-Basavaraj.Natikar@amd.com>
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
In-Reply-To: <20261215103728.2585571-5-Basavaraj.Natikar@amd.com>

Hi,

On Tue, Dec 15, 2026 at 04:07:27PM +0530, Basavaraj Natikar wrote:
> tb_dp_resource_unavailable() queues tunnel_dp_work to pair the remaining
> DP IN and DP OUT adapters once the tunnel has released its HopIDs. If
> the domain is frozen before the work runs, tb_tunnel_dp_work() finds
> hotplug_active cleared and does nothing, and nobody queues the work
> again when the domain is thawed. The adapters are then left unpaired
> until the next plug event.

Hm, when we put the DPRX work to hold during freeze it will keep re-queuing
the work as long as the control channel is stopped, no?
