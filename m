Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844551;
	b=gizVpiigtYdbOzYs2/KcHiDm5C4FO4yeB7RtqfvdmCzg4mMuC84LvPFclal//I6NPujs
	 SyRAkKCXttYsWJBHQxKJMitmWP8bxEMbXstpebun9RGp0WH5zEkqwnqUllxs970KDATIs
	 V/xx1ps1EOS0jdzYKD/5anRC/Ifg6+CIXFlzk8sXi++WZNCoQNGoartX4GsA2wuSGG+1P
	 KZ7pwHPHfG65Q9mkIRMyitVo3+wU8to7rBGyoytG9sWARw9O+hocD9eeGzFJ3mQPknGb5
	 DDhTzhCEHSVFaz827+vQ4D0C70BDn5GK5yCYdUVia05STb8rgHKiwm3rETs78hKj9FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844551;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=PHiFvM9erIEr7+QYDMMz0T85C5ZSaFp4b/5Dlx/9PhQ=;
	b=ki+in+HA8pZ0MlF/Q7dhVaTCsvj6ICb5+ubrdZCCge68vXr3FmKwUzcsE74PjfjcQpMw
	 /4dT4OQz6YoPJavGn5o5NrOXfJa6ri7bxtCDvuzbK04y7UBMGKwUfaVe7hJKuVBZDmaah
	 CE9dY3vblItod5Ok3ufu+zRPWBSNa1U3K6fHo6zLWwSeuKxh0i4kwEPCfBGO45dhyFkG9
	 MxXDeafRIbzwYm1Z6J16I8/V1iOQ/y8sA85i10924QV8QtQk285UyUCrSSp+k76Jv0u5g
	 WIVB0rghKv19syfaX4+343tAa23R9PCU52AUVyW8hqLaoQlYWJ06VYmur3yqV4PWE8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="L/zJeD+n";
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBD1A60A3802
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 09:15:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBD1A60A3802
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L/zJeD+n
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797844550; x=1829380550;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=PHiFvM9erIEr7+QYDMMz0T85C5ZSaFp4b/5Dlx/9PhQ=;
  b=L/zJeD+n9U23DCEVG4ld/ZG7x3xzr4O23AZ1CK/b/npEBxCO6U97LBIX
   2lekAkhjH/OugbwxGLDOPEMv3+4BZD9r3NFx/qrN7A+5SbcIGATkwwKTL
   yocFPZbr3LK5YrHGp77gHjlmjL0ac4XeyytwyiLghESa4B+vVynCb2/q4
   VmrnpZEvj+eBcUk+if7MGd80+FpcdNRW65uDMU9LMBkU1/eiEaAgfPIiX
   yTQhjuz5tunv2XIdGWsbiQvDvndeqVtKIgZjao+GyMfs9CpxTtOyJEov2
   a+tpMhc0kyLDjAuLy/IYXeJJT96qrKlg4O42ibNxDDO/yu7lwyFifVZdB
   w==;
X-CSE-ConnectionGUID: ogA8XtvlTpmt0CEEG7NNEg==
X-CSE-MsgGUID: 2yxW8P5bRsyOT+ILCvKyOA==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6989255"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6989255"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 01:15:50 -0800
X-CSE-ConnectionGUID: /h86fK+cQWCHjTzbOcoXqA==
X-CSE-MsgGUID: uFY62HX3TbyrN6ZOy/cuKQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18474203"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa004.jf.intel.com with ESMTP; 21 Dec 2026 01:15:49 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id A6A9099; Mon, 21 Dec 2026 10:15:47 +0100 (CET)
Date: Mon, 21 Dec 2026 10:15:47 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: =?utf-8?B?5YWo6ZaL44K544Ot44OD44OI44Or?= <zenkaithrottle@gmail.com>
Cc: Mika Westerberg <westeri@kernel.org>, andreas.noever@gmail.com,
	YehezkelShB@gmail.com, linux-usb@vger.kernel.org
Subject: Re: [WARNING: UNSCANNABLE EXTRACTION FAILED]Re: thunderbolt:
 host-to-host link does not come back after replug on JHL9580; delaying the
 retimer scan avoids it
Message-ID: <20261221091547.GC167635@black.igk.intel.com>
References: <CAKj1K6H2qXX=W7D6Spv-ScE_hrwV_TBjTueJS9GLm1qLm3sy_w@mail.gmail.com>
 <CAKj1K6Hd5ubrM6K_ehTBMYYoU+x0Bd5+A7=YQSZFr_p7rL2Fpg@mail.gmail.com>
 <20261217112803.GN210128@black.igk.intel.com>
 <CAKj1K6Fsn--4qyT6R_1P9_bdPwcF=ER-roq-S6KAL02EKOW8sg@mail.gmail.com>
 <20261217135535.GA2780@qnap.lan>
 <CAKj1K6FtPeB9SZyBhAE0y-rsjizNUC5pZ3OVhCCRMTHW2m3M5g@mail.gmail.com>
 <20261218082336.GA167635@black.igk.intel.com>
 <CAKj1K6FVVjDhfLTjR==R1O-EEt6FKjDjYS_gdYcrXko__jWQeg@mail.gmail.com>
 <20261218132643.GB167635@black.igk.intel.com>
 <CAKj1K6EiFkP6pu_=Fpzvd1fLNhZsu2uJMuP5xdcLyNnrtcPdug@mail.gmail.com>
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
In-Reply-To: <CAKj1K6EiFkP6pu_=Fpzvd1fLNhZsu2uJMuP5xdcLyNnrtcPdug@mail.gmail.com>

Hi,

On Sat, Dec 19, 2026 at 06:39:48AM +0900, 全開スロットル wrote:
> Hi Mika,
> 
> > I don't see these, did you forgot to attach?
> 
> Sorry, they were not attached (the mail client dropped them). The same files
> (redacted the same way) are here:
> https://github.com/zenkai-throttle/ms-s1-max-usb4-hotplug/tree/main/logs/mika-patch-20261218
> A short reproduction page is here:
> https://github.com/zenkai-throttle/ms-s1-max-usb4-hotplug/blob/main/REPRODUCE.md

Okay thanks!

> > What if you do: tbset -r 0 -a 1 LANE_ADAPTER_CS_1.LD=1; sleep 1; ... LD=0
> > does it revive?
> 
> Yes, it revived the port. Stock driver (no patch) on one machine, rear port
> 0:1 to rear port 0:3, booted with nothing connected. The first plug left both
> ports dead (link=none, adapter state 1, PORT_CS_1 = 0x00000000, "no switch
> found" and "is unplugged (state: 7)" on 0:3). Then:
> 
>    LANE_ADP_CS_1.LD=1 on adapter 1, 1 s, LD=0
> 
> About 0.17 s later: "0:1: hotplug: scanning", "link is up (state: 2)", the
> retimer read ("disabling sideband transactions", "no switch found" at about
> 0.3 s as before), and about 1.9 s after the LD=0 write "new host found" on
> both 0-1 and 0-3. Both ports link=usb4, LANE_ADP_CS_1 = 0x4822001e (CL0,
> Gen 4, x2), PORT_CS_1 = 0x03220008. No reboot.
> 
> We then repeated it over more boots (8 boots in total; each: reboot with
> nothing connected, first plug, and if the link came up, unplug one end and
> plug it again after 6-9 s). Two kinds of dead port:
> 
>   A) dead after the FIRST plug after boot:            LD=1, 1 s, LD=0
> revived it 3 of 3
>   B) dead after a REPLUG (the link had been up):      revived 1 of 8
> 
> The first plug itself came up in 5 of the 8 boots (no LD needed there). In
> the B cases PORT_CS_1 on adapter 1 was 0x00000000 in two and 0x81220408
> (Pending=1) in six. The one B case that revived had Pending=1 and read
> 0x03220008 afterwards, so the toggle can clear it. For the first B case we
> also tried a second identical toggle, a toggle on adapter 3, and both
> adapters with LD=1 for 3 s: no effect. Small numbers, one machine; we do not
> know why A and B differ.
> 
> (The distro kernel has CONFIG_USB4_DEBUGFS_WRITE off, and with Secure Boot
> lockdown a debugfs file that is writable cannot even be opened for reading,
> so tbset could not be used. We wrote the same read-modify-write of
> LANE_ADP_CS_1 from a small sysfs file in the module instead. The diff,
> the logs and the table are here:
> https://github.com/zenkai-throttle/ms-s1-max-usb4-hotplug/blob/main/lane-disable-sysfs.diff
> https://github.com/zenkai-throttle/ms-s1-max-usb4-hotplug/tree/main/logs/ld-20261219)

I managed to repro the sideband stuck on my side too and reported it to the
hardware folks. My repro is pretty much, loopback and then:

# tbset -r 0 -a 1 "PORT_CS_2.Data[0]=0x5453414c"
# tbset -r 0 -a 1 PORT_CS_1.Address=0x08 PORT_CS_1.Length=4 \
        PORT_CS_1.Target=2 "PORT_CS_1.Re-timer Index=1" \
        PORT_CS_1.WnR=1 PORT_CS_1.NR=0 PORT_CS_1.RC=0 PORT_CS_1.PND=1
# sleep 0.02
# tbset -r 0 -a 3 PORT_CS_19.DPR=1; sleep 1; tbset -r 0 -a 3 PORT_CS_19.DPR=0

Then look at the PND

# tbdump -r 0 -a 1 -N 1 -vv PORT_CS_1

However, this is just an unfortunate side-effect of the unexplained unplug
on your system.

> > You may be able to check it from the BIOS. Sometimes it's part of the BIOS
> > image itself so upgrading the BIOS may also upgrade the PD.
> 
> Thanks, we will check the BIOS versions. Both boxes fail with BIOS 1.09 and
> 1.12, so a plain BIOS difference between them does not explain it, but we
> will ask the vendor whether a newer BIOS (or a separate PD update) exists.

Great.

> > Okay, I suggest also to try the mainline kernel just in case.
> 
> We will. Which version would you like, the latest tag (v7.x-rcN) or the
> current mainline head? With Secure Boot we have to build and sign it
> ourselves, so a tag is easier for us.

I suggest the just released v7.4.
