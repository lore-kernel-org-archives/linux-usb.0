Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796625909;
	b=iauESHmGsb7iXrkVu6PNsi178JFKSK/4/aiByulOdbSUKZzajWprZeWRsLNBcDOovdyA
	 +t/UqslNWIx0Jpop2z08PYSKNyl2KSRk/BEn2kBr6kpOMNmN+gscqySzGamrdFrbPAsn9
	 Ka6svyPnIXd+at+jmFUwWmkn1SZsWU9Bhrifr80LLN/NMcV0KqycONOB54KuynukWV682
	 cToVjtla+EjRQ+HoWdMO79kMPfwQ0HZLF25b641W6H+QrMNwfmrVAavAdY2kytroF2rBm
	 MadOBXa78Igl4qIQGgRq5HvkIU9gW6PX69xy0pyTBVp816I6Vy7bpqizDX1eQLC/VrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625909;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=TZ/J2bGabhI38//TEAd5mBLfB0hV+jICnR6xi7MwY04=;
	b=TYcjaJpnXtp5K5ql+n8O43i6z4QFcdBKEeLUKMmz6RxEbfcEjRDR8tbJ9PbniTVOjKb9
	 FH26G4VMEqDchv8UAN6k94ROueWoKdq0MoMp7Xdlu3x1tmAXJyZmpacUAltulL65av4iM
	 6UCow/mln+86FJ/7vROfdFlBueOiExcNvHyAEVtfWXfL1P7t+ZETaOq6qEeRy4RhtBJ92
	 DN7OgQw4d5Bgeey6OTD9A+nf8eXRmXWQfQr/oSVqD3q5xPBYm2Pdi3mNosNhJlrmtV5G0
	 +PTiMhvGIUnpjNUeyKjUJ5Mp+3q5BLF2K4kwHBCGynk41pLRFEJAXgKftlmyLdFIGhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JDrneAzp;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E88C606A31D
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 06:45:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E88C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JDrneAzp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796625909; x=1828161909;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=TZ/J2bGabhI38//TEAd5mBLfB0hV+jICnR6xi7MwY04=;
  b=JDrneAzpGw2xGTzM+lplqXva1WHweDyeCTeuWFBUeWF+MZPacXLUKAEb
   5k7Bly8SpX2manvdXfZI3o/Gb3W2nsthiuVNqX+Fqaz5bjqHK1SXJouJh
   ZmOgtdPEEjRiE6X7l+mYcI4gj2ZXXWy13xpAmwM9Ez/rKp9fMU8qPZT9U
   JIo8lfuOJS4+WO7KPdqeXaZCZtxHzIMruqUiIYzWpIvaVlFC4kCI4LBdf
   ywFgbsj9NF0eSWPkslR6seQPJ3065ZUeuNXx//4heGBKXCxVv9BAfW7q1
   g0P4DKgKLMuHF/nProU2dKCkBuVXWL1r7hq9NSh+jk0p0Z9zLBSeV5TXZ
   A==;
X-CSE-ConnectionGUID: oP6vTrQzSH+29OWov56H8g==
X-CSE-MsgGUID: XTO0fegMQFGJi6EsBTzbgA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5414764"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5414764"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 22:45:08 -0800
X-CSE-ConnectionGUID: fTae6103Q7K2yqTeF75L3Q==
X-CSE-MsgGUID: E3morpfsSw+5f/odsOCrNg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="16625174"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa013.fm.intel.com with ESMTP; 06 Dec 2026 22:45:01 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id AAEAA98; Mon, 07 Dec 2026 07:45:00 +0100 (CET)
Date: Mon, 7 Dec 2026 07:45:00 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: Achim =?utf-8?Q?L=C3=B6bbert?= <aloebbert@gmx.de>
Cc: Mario Limonciello <superm1@kernel.org>, linux-usb@vger.kernel.org
Subject: Re: [REGRESSION/BUG] thunderbolt: ASM4242 fails to restore DP tunnel
 after resume on Ryzen 8700G (7.4-rc4)
Message-ID: <20261207064500.GI953667@black.igk.intel.com>
References: <UCVQtIkrSxeOKGOgiChTpA@gmx.de>
 <8HBCiDgeTTSZCak1oDncfQ@gmx.de>
 <20261204055505.GC953667@black.igk.intel.com>
 <UY2LbMEjT0W71pDNwH4RzQ@gmx.de>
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
In-Reply-To: <UY2LbMEjT0W71pDNwH4RzQ@gmx.de>

Hi,

On Fri, Dec 04, 2026 at 10:19:17AM +0100, Achim Löbbert wrote:
> On Friday, 4. December 2026 06:55:05 CET Mika Westerberg wrote:
> > Hi,
> > 
> > On Thu, Dec 03, 2026 at 07:46:35PM +0100, Achim Löbbert wrote:
> > > On Thursday, 3. Dezember 2026 18:28:10 CET Mika Westerberg wrote:
> > > > On Thu, Dec 03, 2026 at 06:22:15PM +0100, Achim Löbbert wrote:
> > > > > The patch does not apply for some reason, at least partly. Same result
> > > > > for
> > > > > gentoo git-sources (7.4-rc5) as well as on the git respository you
> > > > > specified:
> > > > > 
> > > > > $ git clone https://git.kernel.org/pub/scm/linux/kernel/git/westeri/
> > > > > thunderbolt.git
> > > > > $ cd thunderbolt
> > > > > $ patch -p1 --dry-run <
> > > > > ~/work/patches/linux-usb/0002-thunderbolt-Re-plug-
> > > > > ASM4242-DP-tunnels-once-system-r.patch
> > > > > checking file drivers/thunderbolt/tb.c
> > > > > Hunk #1 succeeded at 3134 (offset -32 lines).
> > > > > Hunk #2 FAILED at 3225.
> > > > > 1 out of 2 hunks FAILED
> > > > > 
> > > > > Wonder why hunk #1 succeeds and #2 fails and thought better ask before
> > > > > strange results are generated.
> > > > 
> > > > You need to check out the "next" branch:
> > > >  $ git checkout next
> > > > 
> > > > then apply the patch.
> > > 
> > > Thanks, that applies and builds now.
> > > Testing from console without kde-plasma/wayland:
> > > 
> > > First 'cat mem | sudo tee /sys/power/state' resulted in: Device or
> > > resource
> > > busy, monitor went dark and entered power saving mode. PC stayed on. No
> > > clue why.
> > > 
> > > Second try: PC fall asleep and monitor entered power saving mode. After
> > > keypress PC resumed but screen stayed black in power saving, even after
> > > multiple key presses and waiting for a minute.
> > > 
> > > In both cases I had to remotely ssh and manually active my hook script and
> > > run it twice (pre/unbind & post/bind) to make the monitor wake up again.
> > > Log attached.
> > > 
> > > DP2/status was disconnected in last case. I think it was connected with
> > > last log yesterday.
> > > 
> > > [    0.000000] Linux version 7.4.0-rc5-x86_64 (root@dt8)
> > > (x86_64-pc-linux-gnu-gcc (Gentoo 16.2.1_p20260926 p1) 16.2.1 20260926,
> > > GNU ld (Gentoo 2.47 p1) 2.47.0) #2 SMP PREEMPT_DYNAMIC Thu Dec  3
> > > 19:06:44 CET 2026
> > Can you check that you are running the actual branch with the patch
> > applied? The above and the dmesg looks like you are not.
> 
> Sorry too much in hurry yesterday that I didn't notice that the build took the 
> sources from the distro. It was not enough to just cd into the git clone 
> directory but needed to explicitly specify that on the command line:
> $ genkernel --kerneldir=<path to git clone> --kernel-config=<my config>
> 
> Please check that attached new log contains the expected code.
> In the git clone dir, make kernelversion prints 7.4.0-rc2. That' also in the 
> dmesg 1st line now, so hopefully this is ok now.
> 
> On the console I ran 5 suspend resume cycles (with hook script disabled):
> 
> #1: Device or resource busy. Still no clue why. dmesg shows:
> [   90.162280] ACPI: PM: Preparing to enter system sleep state S3
> [   90.465226] [drm:mod_hdcp_process_event] [Link 0] > HDCP_CP_NOT_DESIRED
> [   90.472301] ACPI: PM: Saving platform NVS memory
> [   90.472513] Disabling non-boot CPUs ...
> [   90.472515] Wakeup pending. Abort CPU freeze
> [   90.472515] Non-boot CPUs are not disabled
> [   90.472533] ACPI: PM: Waking up from system sleep state S3
> 
> #2: PC actually enters S3 sleep state and monitor enters power saving state.
>      On keypress everything wakes up and screen turns on after ~5-6 seconds.

Yes, I checked your dmesg and at least from TB/USB4 perspective the tunnels
are up and working and it can see GFX reading DPRX caps.

So I think this patch is fine to go out. We are in -rc6 so I think we can
make this one still for v7.5, let's see. I'll send it out this week.

> #3: as #1, Device or resource busy
> #4: as #2, ok
> #5: as #2, ok
> 
> That looks good to me, although I have no explanation which wakeup pending 
> disturbs entering sleep. On the net I found hints how to disable some wakeups, 
> so this seems to be a common issue which I have not investigated yet.
> 
> One more observation: after 1st successful suspend/resume cycle ethernet drops 
> from 1Gbps to 100Mbps and starts lagging my remote typing on ssh connection. 
> Not sure if this is related, but I never had that and wanted to mention it:
> 
> [  154.633682] Realtek Internal NBASE-T PHY r8169-0-500:00: Downshift occurred 
> from negotiated speed 1Gbps to actual speed 100Mbps, check cabling!
> [  154.633709] r8169 0000:05:00.0 enp5s0: Link is Up - 100Mbps/Full - flow 
> control off

Hard to say why this happens but definitely not related to tunnels.
