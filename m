Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255938;
	b=eKI83VSzd8n9+yoOuVf0YR2yOXeOOREBfqr4L/ufMCWScCO47mcmVRHOXalV+lqrqXbi
	 iko/atH3XUvgCuC0EcUePD9WahK184nY+2aL88fUg3Lv3ZB4Awpp+fuPDJKM1cCND1FRn
	 Ud4pRnZEJfe4+UDPH37P5O57erX8cfbRm4Fgda1qaX1QTyLkLWhUxRbT3D2GrBL9GKYs+
	 AjGR836Tj+bX/xSB8woi0GUbLfh2jpitc8sAzKawLGatmxHUzmugLT8leRyBliszCs8H1
	 JkF9te+Q/pOlOZau2bQgEj6Ih9FyQt+aao9W4uWLxfTX6Xz0ytFPrdeEIpY4yNqKoGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255938;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=bLJBA0bDzLLU/5sX7rcmQoOPskLlFCDBD66KNnFeXm0=;
	b=qVZygpD9dQiAkZHXlymH5uM+/cx4kVNnN5uVMnWIwimOm96ECNwEAP9rczzW0PW3yX4n
	 Ge5DsaDkWfIE60awK8xSurz9QM9pA0+hztgmKPBiUjNRWQFFSR5mVQsGzDSbkFuY2W2br
	 bGlbfPHuiYin7qNwNgBwGpX0E2Otl11x6cX0FtOH9zgaz5GHZEqTU54qfdsQqH//5flv9
	 MA03pi81LUCOlKxQqaexGH6AVBjH09jyaozSUhel6UiJd7SeFX4AoZQ+aURm8Qdrrj2fd
	 2bGm/cK5x42z9RR/U7QuGXCnC7DzCPdaAXH16XrFjgVXdb0aQWvDYAXwcJuJmXbkIDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MTZDchoj;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11987606A31D;
	Mon, 14 Dec 2026 13:45:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11987606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MTZDchoj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797255938; x=1828791938;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=bLJBA0bDzLLU/5sX7rcmQoOPskLlFCDBD66KNnFeXm0=;
  b=MTZDchojLxKR9umK8DRSLTbBpXNytu4YViEJhMdVA01G/6d7wMAx0YmK
   FRsJ6I/vSuYTadDaja7MVdNbLQdCUPjRj333SiqIinFHMPAlS1iZ0T6Be
   irfWtotf+fB21Gy9T9nf3TNjVw8sQwhX9MUvkne3T0KB/ZgiEWMor6Hy3
   8Z0ppV4F+GH1wo1kT3dv5h82XZdwLY3d46b0dlrYqRLaUTHtRuszxuNCk
   5NnkJIEZqy8ePS5No/QQNy3FHc6m3j95l7DkFH6H24w1gLtq9qTHTP0oz
   vOpQ+8QpIvaTBtZxn5ExLSCaIXo11gc/Q+2xeWm7RfGW5tksILl33GGGw
   A==;
X-CSE-ConnectionGUID: NiYge6dwROuZENaQJBwYDQ==
X-CSE-MsgGUID: kdmZMY0uT5mqNvUL/gYnHQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6298837"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6298837"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 05:45:37 -0800
X-CSE-ConnectionGUID: 5fl/9jArSyG6BL7yEkj04w==
X-CSE-MsgGUID: Ly6RBwbCQpegNpinHj2SSA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="18296366"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa012.fm.intel.com with ESMTP; 14 Dec 2026 05:45:35 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id AFAF79B; Mon, 14 Dec 2026 14:45:34 +0100 (CET)
Date: Mon, 14 Dec 2026 14:45:34 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: "Gao, Jianfeng" <jianfeng.gao@intel.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"Li, Yifan2" <yifan2.li@intel.com>
Subject: Re: [PATCH] usb: typec: tipd: mask interrupt across suspend to fix
 IRQ storm
Message-ID: <ax_y_sC9ICVDPkj8@black.igk.intel.com>
References: <20261201084650.3697134-1-jianfeng.gao@intel.com>
 <axKyXwO8yBzy8c5M@black.igk.intel.com>
 <PH3PPF310D5CFFC5E4CF15FE1A9A3F655F58E552@PH3PPF310D5CFFC.namprd11.prod.outlook.com>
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
In-Reply-To: <PH3PPF310D5CFFC5E4CF15FE1A9A3F655F58E552@PH3PPF310D5CFFC.namprd11.prod.outlook.com>

On Wed, Dec 09, 2026 at 05:53:39AM +0000, Gao, Jianfeng wrote:
> > -----Original Message-----
> > From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
> > Sent: Friday, December 4, 2026 8:30 PM
> > To: Gao, Jianfeng <jianfeng.gao@intel.com>
> > Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>; linux-
> > usb@vger.kernel.org; linux-kernel@vger.kernel.org; Li, Yifan2
> > <yifan2.li@intel.com>
> > Subject: Re: [PATCH] usb: typec: tipd: mask interrupt across suspend to fix IRQ
> > storm
> > 
> > On Tue, Dec 01, 2026 at 04:46:50PM +0800, jianfeng.gao@intel.com wrote:
> > > From: JianFeng Gao <jianfeng.gao@intel.com>
> > >
> > > When tps->wakeup is false, tps6598x_suspend() left the IRQ enabled
> > > because
> > > disable_irq() was gated inside the "if (tps->wakeup)" branch.
> > >
> > > During hibernation the parent I2C (designware) adapter suspends right
> > > after the child's freeze callback, so with the IRQ still enabled and
> > > the type-C line still asserted, tps6598x_interrupt() keeps re-firing.
> > > Its register reads now fail with -ESHUTDOWN, the handler bails with
> > > event1/event2 == 0 and returns IRQ_NONE, so the line is never acked
> > > and the handler loops, flooding the log with "failed to read ..."
> > > errors until the noirq phase finally masks interrupts.
> > >
> > > Mask the interrupt unconditionally in suspend and re-enable it in
> > > resume, keeping enable_irq()/disable_irq() balanced. The wake-source
> > > arming stays conditional on tps->wakeup.
> > >
> > > Fixes: 481735d64794 ("usb: typec: tipd: Support wakeup")
> > > Cc: stable@vger.kernel.org
> > > Co-developed-by: Li Yifan <yifan2.li@intel.com>
> > > Signed-off-by: Li Yifan <yifan2.li@intel.com>
> > > Signed-off-by: JianFeng Gao <jianfeng.gao@intel.com>
> > > Tested-by: Munirah Izyani Mohammad Amin
> > > <munirah.izyani.mohammad.amin@intel.com>
> > > Acked-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
> > > ---
> > 
> > Where is the changelog? This should be v6 or v7.
> > 
> > Thanks,
> 
> Sorry for the confusion. Nothing changed. I'm not familiar with the upstream steps yet, so I rebased and tried it again.
> Thanks

https://docs.kernel.org/process/submitting-patches.html#don-t-get-discouraged-or-impatient

Thanks,

-- 
heikki
