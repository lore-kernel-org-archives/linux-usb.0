Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796049297;
	b=1nyj9Frbxeni2Vey9hWf6en9SUzhN20jM2U9U0Dwc76Olirpc7T3oDjhW5FmRLpmr+ec
	 hSO6Z2NW0h/TGRvjuTvnCvSBvC8zEvftFyOxrzYL0ml1UbMau6MBEjNCWz07iUHnfxdz8
	 fHoiG54v9g8I2vp0x06Z2Rrae7CJ1vfhvDjJcUhj0o0s1PMM7GugrWHi17l2xgYiKulkZ
	 KDp0xG7Rv4dfFijDtISYm59JeMinH2tbLpiebUh7wAU///vUieL9pmuUthkK2ouRV01UV
	 qUo6Zmij06JjPB+OnX9HO3TKPg3Q54IcJGflo7WAowImmYpMc9uLFif6jUdQekRn4rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049297;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=o0M7UzHhDPFSAu9CJUM7e2bnuEPKI55twBsrJu20yNs=;
	b=M2By8Pmn3H0f5QEbxlzG6RUMe6XPv7adaSOt09grTkK5buWuAAmKPmMcp+RyQOeLij3p
	 +G10UsmBSFahmn8JA6Y1S+WD4+BJVGZBPffo+TQK/AK/p7BFWS5paQjcxw6A+WQxBnFUg
	 ZECw7GWqyeiHd/rdHgahp10UqP5obQ+lEiaK5JJyk1LdXB30JXJ2GVSeWzZzU8yvnDrUe
	 X90s8RpM0Un1d1FpbXy4zATqlXLqYYmCT6jqpkD2VwZCCjrgqFH+dZ2roZwpaYAWpuheE
	 Vzjz/90lG89kXGmg8C/RwjuiVET1ZaC6t2CpF5Ru3yrhPgjmA4Y9oFJhlrTvmtmc4Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nZFqsvN+;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E2C3606A31C
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 14:34:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E2C3606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nZFqsvN+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796049297; x=1827585297;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=o0M7UzHhDPFSAu9CJUM7e2bnuEPKI55twBsrJu20yNs=;
  b=nZFqsvN+vyjfBXjlgvGiKU7W+GykgFVk+L5AMMDn1mPSPTysZw3liuMs
   2vz/HFHOYVpYz3kPPZ8wmF5Peus/KCuUhjcLXinEqqc8EYWyZ30fsaFG6
   uEkJwxWwJvnenOTTdXj18gDXq0cV3bpIaKexo44jJk34uSVcF1ETccsod
   NKp7gEUFhTdkcS6xiGgSZ2sY9xjJKMkz4k/1+wj4eSKvo7XpLIOyJkC/A
   mujDOPgRYoJFM9ifCKTyobwxqoneU13PtKlBt+yRdcaOhLzv8u6oVozXF
   O5LmBz5ufeHeWzs8Pw2HYRU2gdr1kPWjRkn1pX40v8rxxAF/m5ncW0oFC
   w==;
X-CSE-ConnectionGUID: UiCK5CXZQe2T1rBLHws7Jw==
X-CSE-MsgGUID: IFVRV7geRj+YKIh7VcdbQA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4869120"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4869120"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 06:34:57 -0800
X-CSE-ConnectionGUID: cKRcp/MFRHepoZmpSFvMaQ==
X-CSE-MsgGUID: fjAtKqdRRwiBzp6CqU1kSA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="12978123"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa002.jf.intel.com with ESMTP; 30 Nov 2026 06:34:56 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id 3FA2498; Mon, 30 Nov 2026 15:34:55 +0100 (CET)
Date: Mon, 30 Nov 2026 15:34:55 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: Peter Walker <peter.walker78@gmail.com>
Cc: linux-usb@vger.kernel.org
Subject: Re: ucsi_acpi: "bogus connector number in CCI: 2" flood on Acer
 Aspire A14-61M
Message-ID: <aw2Jjyn-nzNRAlaD@black.igk.intel.com>
References: <CAPv=dGA4maJEzJ1mt6udD71WFD8SbxGFfun5Hg8PpvGEb038HA@mail.gmail.com>
 <ausGNtWlRzZN29ux@black.igk.intel.com>
 <CAPv=dGA6ygdQ8StHwht6nPJZyb2FTH0n03txOOWhb4SSHkG9zw@mail.gmail.com>
 <CAPv=dGBgnxKoyOrcbKBwym5sm3M9+oO+L5R1do7pP9X6cBDXUg@mail.gmail.com>
 <au4TbIvSBLxIWxnQ@black.igk.intel.com>
 <CAPv=dGC9FCbqW1hBnRz8Axy8FmdD4vohFZ+Q03fmsz3pDRod4Q@mail.gmail.com>
 <avR7Akf3n4G6QKtz@black.igk.intel.com>
 <CAPv=dGA4CoZrBVs7RGDmuXfb5YqPcR5hmYh7uUVsRcShbeT6hg@mail.gmail.com>
 <awBfrbFPUvcrS1Xg@black.igk.intel.com>
 <CAPv=dGAmc_ifS84U1YHbJ34FAACVrEob6N-MSCHqgN-L=z2bSA@mail.gmail.com>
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
In-Reply-To: <CAPv=dGAmc_ifS84U1YHbJ34FAACVrEob6N-MSCHqgN-L=z2bSA@mail.gmail.com>

On Fri, Nov 27, 2026 at 02:33:22PM +0000, Peter Walker wrote:
> On Fri, Nov 20, 2026 at 03:56:45PM +0100, Heikki Krogerus wrote:
> > > Not until now, sorry. Reported to Acer UK support today, case
> > > 261119-000931, with the readings and the SSDT31 disassembly.
> > > I'll let you know what they say, by 3 December either way.
> >
> > Cool.
> 
> Acer have answered, and they won't fix it. On 23 Nov they said the
> laptop is only supported with Windows 11 and marked the case solved.
> I wrote back that the connector count comes from their own firmware
> whichever OS asks, and asked them to pass it to the BIOS/EC team or
> tell me plainly if they would not fix it. Today they replied:
> 
> "We would prefer to keep the firmware unchanged, as the device is
> designed and qualified to operate with Windows, where it is
> functioning as expected."
> 
> I haven't checked how the ports behave under Windows myself. The
> factory Windows install is still on the disk, so I can look if that
> would help.
> 
> I'm happy to test anything you send.

Okay, I'll see if I can prepeare a quirk for the bogus connector
number issue.

Thanks,

> On Fri, 20 Nov 2026 at 14:56, Heikki Krogerus
> <heikki.krogerus@linux.intel.com> wrote:
> >
> > On Wed, Nov 18, 2026 at 09:30:30PM +0000, Peter Walker wrote:
> > > On Wed, Nov 11, 2026 at 03:26:10PM +0100, Heikki Krogerus wrote:
> > > > Okay, but it would not help in any case. The first problem is that the
> > > > PPM reports the wrong number of connector, right?
> > >
> > > Yes. GET_CAPABILITY reports bNumConnectors 1, while Acer's SSDT31
> > > declares two connectors under \_SB.UBTC, CR01 and CR02, and port0 is
> > > bound to CR01. Both USB-C ports are on the left side, and connector 2
> > > is the rear one: with the charger in it, GET_CONNECTOR_STATUS(2)
> > > returned 0x000000000000000153851545222b0000 (connected, PD sink, RDO
> > > 0x53851545) and GET_CONNECTOR_STATUS(1) returned
> > > 0x00000000000000010000000020000000. Those readings are from 6 Nov.
> > > The BIOS is still 1.29, the newest Acer offers, and the DSDT and
> > > SSDT31 are byte-for-byte the same as on 20 Oct.
> > >
> > > > That is a pretty obvious FW bug. Did you report that to Acer?
> > >
> > > Not until now, sorry. Reported to Acer UK support today, case
> > > 261119-000931, with the readings and the SSDT31 disassembly.
> > > I'll let you know what they say, by 3 December either way.
> >
> > Cool.
> >
> > > > Can you share the complete dmesg output?
> > >
> > > Attached: the kernel log for one whole boot on 7.3.4-ogc8.1.fc45
> > > (Bazzite), saved with journalctl -k -b, so the lines carry journal
> > > prefixes. ucsi_acpi and typec_ucsi are the stock modules; the taint
> > > comes from Bazzite's gcadapter_oc module. MAC addresses are masked.
> >
> > Thanks!
> >
> > > The messages started on their own 0.9 s after "UCSI_GET_PDOS failed
> > > (-70)", with the charger plugged in. On this boot that error was
> > > logged once, not twice as before. Later in the log the charger is
> > > unplugged and replugged three times, moved between the two ports, and
> > > there is one s2idle cycle.
> >
> > I'll try to take a closer look at this next week. But it sounds like
> > the PPM is not behaving properly also in this case.
> >
> > Thanks,
> >
> > --
> > heikki

-- 
heikki
