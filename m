Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649317;
	b=090AIs7danuibUv37zskFV0XKJY2oslp1UUrUW2zF0f38jgW5bybVxmc5jNT+KP4WE++
	 Bb1cYHrwxP6AtcNtpSLO8CWZUa8+RkcysamVrakrVYx9N0cCe44FVulV+ItJGF2cwxzik
	 jBaRVLQCeSulzSvXE1NXGS6IWQUmo+ten3s3D5jELXGEQKeCK55l+xpmonqS5ZxWGZJ/e
	 Hu8pt6FVkqEDS9pVA3+P1iTIewYLtdr8PB9YTb8uuH1v0roDjU0P4z2UUcF5ePaxhE2fE
	 Ay2iC+3G5hu8o1zaS+Rf6AwYV/walOaellbG1GtPkzHMflubCgati2+vO4EA54+06Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649317;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=/xwdsI6OtW5V4quI0+UD4Gep18CaSZ7mWR/xL71oYm8=;
	b=qr+P17oBmaInIHCQ7m7yU/QXbS/PMhp75ElGq07oMXjHZoDfiTE4f3WwYmcBxAqJOn4P
	 EbYAwHMRIB/uzPXaqCHnmIHMN0O85W4eUPkKmLbMpBxfL3R8QHbG2E97WScZGepOff9+L
	 /WdngDSdhkBoDtox9nPGL6p49RXXFVWac5XEn/bY4sjo/0j4Jf7ddFQ/FJWhLYo9KQM3c
	 4CANDTQhC/Utnqj5cr82cMzfWe1YGLT2UmfG7t9tFKaVcMpA4doLd6f8bpoO11kKcyVQ4
	 DJOw0+oTPhZS9TqqjEJAMlhpwokcavl2m50XxcpLtlOmQKwE+4hNb7IizXAaErf/uJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RppOYJYV;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04F4D606A326
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 13:15:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04F4D606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RppOYJYV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796649317; x=1828185317;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=/xwdsI6OtW5V4quI0+UD4Gep18CaSZ7mWR/xL71oYm8=;
  b=RppOYJYVP8XQKBi2RYag90lWorSEpio84Joj6hx9NQqSwTABzR+Anb/1
   S8Yx9G/7azt6rrRb5DcgB98b+ps25TjX2F7iB6fIbhBLAQ6aPsGsDPuVm
   hPttCrSMoicvzoqhH6JmoSxcuseyaF96Pzak6PlD7pq6VEmEgVyy49ORz
   Pb96tZJ1ruPTIm2327ZBvhwQRcX2as8Cx3JkInxwJdMRxEmn4XMsn2zo2
   L/0OlnxB2zf0Qph6vTFyKhZq4A2h20aP4FpJBNPS9+lrqrQgKW2M4gUrj
   qE4mduRKB2yofjDwxFUDX/Sb5soXNUN1NLEDOxt0ZksrWDKAszdbsnQt0
   g==;
X-CSE-ConnectionGUID: qGnZQWjVSI+k0fm65QXOHA==
X-CSE-MsgGUID: h2atTR3QRPObTDVIOSHYFw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5567493"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5567493"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 05:15:17 -0800
X-CSE-ConnectionGUID: VrV3EUEiRIG1G0aDj5H7/A==
X-CSE-MsgGUID: EYxcTO7wS2aoYF6bmU7Iew==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="16331560"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa012.fm.intel.com with ESMTP; 07 Dec 2026 04:47:56 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id 5B6C398; Mon, 07 Dec 2026 13:47:55 +0100 (CET)
Date: Mon, 7 Dec 2026 13:47:55 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: Achim =?utf-8?Q?L=C3=B6bbert?= <aloebbert@gmx.de>
Cc: Mario Limonciello <superm1@kernel.org>, linux-usb@vger.kernel.org
Subject: Re: [REGRESSION/BUG] thunderbolt: ASM4242 fails to restore DP tunnel
 after resume on Ryzen 8700G (7.4-rc4)
Message-ID: <20261207124755.GP953667@black.igk.intel.com>
References: <UCVQtIkrSxeOKGOgiChTpA@gmx.de>
 <20261207064500.GI953667@black.igk.intel.com>
 <20261207065112.GK953667@black.igk.intel.com>
 <cwxUul9-QyWbapALEU1JKw@gmx.de>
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
In-Reply-To: <cwxUul9-QyWbapALEU1JKw@gmx.de>

Hi,

On Mon, Dec 07, 2026 at 09:00:48AM +0100, Achim Löbbert wrote:
> Hi Mika,
> 
> On Monday, 7. December 2026 07:51:12 CET Mika Westerberg wrote:
> > On Mon, Dec 07, 2026 at 07:45:00AM +0100, Mika Westerberg wrote:
> > > Yes, I checked your dmesg and at least from TB/USB4 perspective the
> > > tunnels
> > > are up and working and it can see GFX reading DPRX caps.
> > > 
> > > So I think this patch is fine to go out. We are in -rc6 so I think we can
> > > make this one still for v7.5, let's see. I'll send it out this week.
> > 
> > I CC'd you another ASM thread where the problem went away with FW upgrade.
> > Can you please check if you have FW upgrade available and if yes, if it
> > solves the issue.
> 
> thanks for the info. That other thread exactly describes my issue.
> 
> ASM4242 FW upgrade would be part of the BIOS update, I assume. According to
> https://www.gigabyte.com/Motherboard/X870-AORUS-ELITE-WIFI7-ICE-rev-10-11/
> support#Support-Bios
> 
> latest BIOS F13e as of Oct 18, 2026 is already installed here because my hope 
> was that it might fix the issue, which it did not. I also tried many 
> combinations of BIOS settings without success before starting this thread.
> 
> Current ASM4242 version here seems a older as mentioned in the other thread:
> $ cat /sys/bus/thunderbolt/devices/0-0/device_name 
> ASM4242
> $ cat /sys/bus/thunderbolt/devices/0-0/nvm_version 
> 200011.240521
> 
> I am not aware of a possibility to update ASM4242 independently of the MoBo 
> BIOS. Updating from unofficial sources introduces the risk to brick the board.

Right, I don't recommend that either.

Sometimes it takes some time for the OEM to take the update to their BIOS
image, sometimes the don't do it at all. If the latter happens then we do
not have much of a choise except add the hack^Hchange to the kernel. I
tried it on my side on Intel and that worked fine so there should be no bad
side-effects.
