Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859726;
	b=Jh9kyFaETDEz1Afq3Bb3NwP+syDTOHSGqbfbW/zTSxuI42E7dqc6ew9ZvGdtETsDqKa0
	 iZLDnpCY0WhhlG71XrwN3/WkiW9AjAW5iALx7ZlbzpvAk2nob1d98VTub5ezuCLS3y1uf
	 frzUGGd6n9few7/IUnsBPds8LDJBJQSbBlM/NpEhzvfctO5VkcdDYc19lc95aktFcyCRg
	 K5u3I8IGRvbQzntm4YuZZo1NRAHjRcrFwW8ZeBpRyepefrFBum1grazMdtwCHTMIfIBOH
	 330uujHoiK+iIFyx1vtyygkUpN2ORE35qSdg7hJGH0hjVxjFlPMCupcay4c21+svFNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859726;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=zZQq9P6mL+m6iITOXgs+sHNQf4Kb+b8jyoBvVZBrsUo=;
	b=MESAfMMKGv290r6KYh2mSZQzhXzTuIXNkmRfKg7cQaGHTOylP+k4hl6aGQ8sKKSdrT4G
	 9OFioDJkcHE3EXEe/MEK9HwjLm4AKyu1aW+lUSaGmJiMtM12QBiPsRITQltUHHd3aI+f/
	 XVuOhKYt7G31kSrR3HwOwl1FRNJSfoJwYlBlx7QCJJOE3EYCA1NmwXjVLs0ktjE3i/d9I
	 5KtA2rc6VaDeiQc4kDcltsXE3P/okjreQkL0AOBMTncxXd8ZFagWr99T6TqLQdcfOqN0x
	 0W43g28DqAUpx3gHlRfjJzqnV3r7/f8Z/VuNoPn/SsCYd86ivsCG7hV7NO/ie59Vskg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oD7wluTd;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4120F606A333
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 13:28:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4120F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oD7wluTd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797859727; x=1829395727;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=zZQq9P6mL+m6iITOXgs+sHNQf4Kb+b8jyoBvVZBrsUo=;
  b=oD7wluTd+tD/ZtQ+UJAC8+uwKWOpcwRZeEnGwAsZco/+v4MEWfS6RjiZ
   bWUYJRvXM910PolYilosg8Qx5eOtVJIWreL4UTVtTk7VnZrg0F1eEiAxA
   nu68p9x8ZlSFt1Vh2unV8OrRnb+pMHup692mq6jzk5QZYzngk5vNd+AeX
   DZEirkpCvqFYIipuHi9bs2pzrRb21YTA2z36Ma/Xgihv9A9h4N/vxKiDH
   mPhdV8IP/F4GVYia7LeJpQgXlpLHNPBaQYH49HhxF1iom3bq7qZEEJRcl
   XlIV0MJUmTuQkdw3w9f5yAm3coi516dWZR8UlIx37rMnCNFaCunHmTPsd
   A==;
X-CSE-ConnectionGUID: ovIQXwbBRNChRAB9elTT7w==
X-CSE-MsgGUID: sdiO2hzHQrKlz++6l1JBWg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6809503"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6809503"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 05:28:46 -0800
X-CSE-ConnectionGUID: QFlT20MxTnSp4GIbevQakQ==
X-CSE-MsgGUID: atgRxqKbSqaR4erh58kA4g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18515614"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa004.jf.intel.com with ESMTP; 21 Dec 2026 05:28:44 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id 16DD199; Mon, 21 Dec 2026 14:28:43 +0100 (CET)
Date: Mon, 21 Dec 2026 14:28:43 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: =?utf-8?B?5YWo6ZaL44K544Ot44OD44OI44Or?= <zenkaithrottle@gmail.com>
Cc: Mika Westerberg <westeri@kernel.org>, andreas.noever@gmail.com,
	YehezkelShB@gmail.com, linux-usb@vger.kernel.org
Subject: Re: [WARNING: UNSCANNABLE EXTRACTION FAILED]Re: thunderbolt:
 host-to-host link does not come back after replug on JHL9580; delaying the
 retimer scan avoids it
Message-ID: <20261221132843.GD167635@black.igk.intel.com>
References: <20261217112803.GN210128@black.igk.intel.com>
 <CAKj1K6Fsn--4qyT6R_1P9_bdPwcF=ER-roq-S6KAL02EKOW8sg@mail.gmail.com>
 <20261217135535.GA2780@qnap.lan>
 <CAKj1K6FtPeB9SZyBhAE0y-rsjizNUC5pZ3OVhCCRMTHW2m3M5g@mail.gmail.com>
 <20261218082336.GA167635@black.igk.intel.com>
 <CAKj1K6FVVjDhfLTjR==R1O-EEt6FKjDjYS_gdYcrXko__jWQeg@mail.gmail.com>
 <20261218132643.GB167635@black.igk.intel.com>
 <CAKj1K6EiFkP6pu_=Fpzvd1fLNhZsu2uJMuP5xdcLyNnrtcPdug@mail.gmail.com>
 <20261221091547.GC167635@black.igk.intel.com>
 <CAKj1K6FV=EPGMfzpTozmQ1WXDkinLVtpfHE=MH3H8CH-K8hPrw@mail.gmail.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAKj1K6FV=EPGMfzpTozmQ1WXDkinLVtpfHE=MH3H8CH-K8hPrw@mail.gmail.com>

Hi,

On Mon, Dec 21, 2026 at 09:11:39PM +0900, 全開スロットル wrote:
> Hi Mika,
> 
> Thank you for reproducing the stuck sideband and for reporting it to the
> hardware folks.
> 
> > I suggest the just released v7.4.
> 
> We tried it today (kernel.ubuntu.com mainline build of v7.4, both machines,
> two crossed cables, one run each). It behaves the same:
> 
> - Booted with both cables plugged: both links up. Pulling one cable and
>   plugging it again left that link dead: unplug event 164 ms after the plug,
>   "no switch found", PORT_CS_1 = 0x81220408 (Pending) on both ends.
> - Booted with nothing connected, then plugged both: both failed, unplug
>   121-147 ms after the plug. PORT_CS_1 = 0x81220408 on one machine and
>   0x03220408 on the other.
> 
> Logs:
> https://github.com/zenkai-throttle/ms-s1-max-usb4-hotplug/tree/main/logs/mainline-v7.4-20261221

Okay thanks! That was kind of expected result since thare are no SB changes
in the kernel.

> About the unexplained unplug itself, some data that may help. With the
> retimer scan skipped, the drop still came 40-128 ms after the plug, so the
> scan does not seem to cause it. We also connected two machines with two
> crossed cables (rear upper <-> rear lower, both ways, 80 Gb/s cables, stock
> 7.3.0-1004):
> 
> - Booted with nothing connected, then plugged both cables: both failed the
>   usual way (1 boot).
> - Booted with both cables plugged: both links came up in 5 of 5 boots. One
>   machine saw both hosts unplugged and found again a few seconds into boot.
> - Then we pulled one cable and plugged it again: that link stayed dead. The
>   other link, which we did not touch, also dropped about 1.2 s before the
>   pulled one and came back by itself (1 run; the pull may have disturbed it
>   mechanically).

Do you have TB/USB4 device that you could connect instead of host? If yes
could you try with that and see if there is similar unplug and take the
logs and traces?
