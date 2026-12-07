Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652011;
	b=xzZlWrcu00/gVXw9f7/jDnybZ3/DaTos2A9CBZF2pL3lIofwRJC0vg2Gy9FEF3l1NSzh
	 vVtjCrPMxJrlQBvFs4ttrynuMge/3KlaSH2SxMkkfv5tktgvgXjlKKbTyJ/tY2/AVbb3C
	 uprldTKq/MpN20M7HNUJdNGV8yKO1GJa9+/3bkp2k9aLhkZbE7/4Yfq9TcaiT6ueatEkd
	 KJsP/VAsaZ2HojgZZ7RObmfIXWzsEN8taruUIvuBGAzeiXxQF8RRe/ynHgMcJk+82Zaof
	 qIlJFF4oYszzbRHrKZvuxcWsSfpL2Ur5PNzzi2GugMB6KHPqv7kBqj5FoHLv48JWoag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652011;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=fe7u7tIfSJYcrGqUSRvlbWPLN/W2C3CKvndy7yxzquE=;
	b=WEFfwsQe9DBCKq6jjOj4w/2d4xpYEKNPRXZOt8ncwqH62jSLeSZXLc1n8Wo/ORxFO4YH
	 bF9BFMGbmnNSVOf4E5fNGHXJUYkqkYpDhE2m+yWO4zc8uUi3a+Z/fh6wJ3czaSG89dhOo
	 XR96cANoiMkjbmzONoSeoijoQ9gkQRjMx5Yo7gqW5QQ3mAKpdf+B3sJxLbVYiO43SkW/R
	 5yhwgaQ/rIP/xJgH7vXNzuTYXwHcxgX6SWuu1Fz5ENYZBQmBwOxezskX3E/Y6WCrpQ7vT
	 8nOaZe+QKTMAqVM5Kvg9zftF/aBYA8+6IeqEVZOBLsstBjBY4w7npcg3+uYGYkE9BQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JG3OXz6I;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60021606A321;
	Mon,  7 Dec 2026 14:00:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60021606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JG3OXz6I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796652011; x=1828188011;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=fe7u7tIfSJYcrGqUSRvlbWPLN/W2C3CKvndy7yxzquE=;
  b=JG3OXz6Iwsd0JiTwOh6XJCV/HJaE4QpkwC6X6juxov5cX9O+eK05MtcL
   xdGOjA4krssQ9oIGYJZdvpqxIW/+0xJGHkYAiiOrpfNyPGEqpSFj4w2nF
   4Wdmlt3McfhUvVJubbt9qYjI220Tz7QnC9IR04TL29g+b2ovWQw7/8nTc
   IPYtOugttkPIIi4K0ERru5CU6iL964Q/+VPVqpBg/J8zn6gmDnwVwAyI/
   QJl/UhbsHR6CxKLqV6dTeetZoDAEI7Oc9zczaMYXYW6fMD6ScJBBDo6jm
   g7uYW18rf1joAsrq0rV6RkZEsuXcLbNTe1NGH0wNJhhEAU2tPpO3Ce13E
   w==;
X-CSE-ConnectionGUID: wzb4BjeiTRGEalo4EPTvvA==
X-CSE-MsgGUID: vPQNff00QYCcu51E1jVXDw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5465343"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5465343"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 06:00:10 -0800
X-CSE-ConnectionGUID: 0L0vGBPkS1OR6tv0SuD4qA==
X-CSE-MsgGUID: Ta4bQzrKRTWE0GKpGQdY6g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14598954"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO [10.245.244.22]) ([10.245.244.22])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 06:00:08 -0800
Message-ID: <cf107167-69a2-4438-91c5-ba9d01e04ac2@linux.intel.com>
Date: Mon, 7 Dec 2026 16:00:05 +0200
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] usb: xhci: Relax high-speed bulk max packet size rules
To: Michal Pecio <michal.pecio@gmail.com>,
 Mathias Nyman <mathias.nyman@intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Nicolai Buchwitz <nb@tipi-net.de>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261028104329.3d1c8029.michal.pecio@gmail.com>
 <20261206093016.1f242dbc.michal.pecio@gmail.com>
Content-Language: en-US
From: Mathias Nyman <mathias.nyman@linux.intel.com>
In-Reply-To: <20261206093016.1f242dbc.michal.pecio@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/6/26 10:30, Michal Pecio wrote:
> On Wed, 28 Oct 2026 10:43:29 +0100, Michal Pecio wrote:
>> Nicolai reported multiple dodgy high-speed devices still being made
>> which declare out-of-spec bulk wMaxPacketSize and actually require
>> the host to use it for correct operation. Apparently, Windows copies
>> this field to the EP Context verbatim and other Linux HCDs like EHCI
>> and DWC2 do similar things for compatibility's sake.
>>
>> We are also aware of devices like astronomical cameras which use 1KB
>> to reduce protocol overhead, and audio devices with MIDI endpoints
>> that specify unusual MPS like 8 or 4 (the latter was full-speed) and
>> work with larger sizes just fine because they never do multi-packet
>> transfers where MPS really matters.
>>
>> I found that sensible (power of two, 8 - 512) MPS are usable on many
>> xHCI controllers from vendors like AMD, ASMedia, Fresco, NEC/Renesas,
>> and VIA. Nicolai also tested two Raspberry Pi SBCs and a modern Intel
>> machine running Windows 11 and 64B endpoints worked.
>>
>> OTOH, Etron rejects Configure Endpoint if MPS != 512. For such cases,
>> commit e4f47e3675e6 ("USB: xHCI: override bogus bulk wMaxPacketSize
>> values") sets HS bulk MPS to 512, which obviously breaks those dodgy
>> devices that perform multi-packet transfers with other size.
>>
>> Problematic devices known so far use power of two MPS of at least 64,
>> so try to recognize them with this heuristic. Non power of two or
>> small MPS seems to indicate a clueless device which treats bulk like
>> interrupt and specifies intended transfer size; we will use standard
>> MPS here to avoid trouble with potential other HCs like Etron.
>>
>> Reported-by: Nicolai Buchwitz <nb@tipi-net.de>
>> Closes: https://lore.kernel.org/linux-usb/20261020-fix-usbtmc-short-packets-v1-0-903f4d029193@tipi-net.de/
>> Link: https://lore.kernel.org/linux-usb/93d5aeb4-f1c7-9342-7bc5-4b277b4ec55e@veikia.lt/
>> Link: https://lore.kernel.org/alsa-devel/CAE-xCyPhrS6pgY0T9SG0TCubSi0CE2Yd5H=ttOzBmvgrR8fTPA@mail.gmail.com/
>> Link: https://lore.kernel.org/linux-usb/348c50de-f922-8295-ef87-cf5cdea5c7f4@gmail.com/
>> Signed-off-by: Michal Pecio <michal.pecio@gmail.com>
> 
> Hi,
> 
> Gentle ping about this one. I'm not a big fan of out-of-spec, but this
> seems to be widely accepted as necessary evil (we can also add NVIDIA
> Tegra K1 and Texas Instruments TUSB7340 to the tested list).
> 
> Windows seems to take this for granted so much that it can't configure
> my DIY 64B maxpacket device on Etron - it looks like they don't make an
> exception for Etron, we will.

If this is how Windows does it then I guess its works reasonably well, and
we can use it.

xHCI specification also says the bulk endpoint context max packet size field
should be set based on value in descriptor, not hardcoded to 512.
Max Packet Size = Endpoint Descriptor:wMaxPacketSize.
So in that sense this also fair.

Still wondering if there's a regression risk in cases where device reported incorrect
max packet size, but it worked fine with a xhci forced 512 value anyway.

Makes sense to me to add it to get those devices working, we can revert it
if there are unwanted sideffects.

Thanks
Mathias
