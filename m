Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798613055;
	b=LgrVnYvnqngzRRV4A6T6nPImhf9PdZZEvbk8L7uvvKOaXe+YTL1Z9WtLVeKN5wcqGATs
	 RNmi58ImyF75vo0gk+1oNvgH8G/hKrl6IfIN7Wdc3tnKzK6hoFyXNm+9YzoAARg4jpF2C
	 LHlFEVi5SyMw7wOXB+0lGWLRmsAoRiu+2qs3C6RPjE/glGjh8zBrrHLwMMUCnV4znlZUZ
	 cUxQsF0sp8QWtI27k1T6HoZk5eTxAmU9SKIDniaQDATQG8YLxSccb1D7628ezEm4zbW7s
	 zZNj2og8SfalM90dfaIfJGziazrZEf425i1XuXqUzExZGCG4H6FTGvftX06Jy6ZXBcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613055;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=5ZoPBskJupb0AL/6XPPjxp/f0p8IjNWi44Va1E1/syc=;
	b=kWVVNpWqW1l3UWiUXyXUIWJ6lGlYy1XbWhe53nQX13NiB25V/QkczSpvKYX6SvXVuZJw
	 jOMKE4KLCEU9gVyiLwAyKYJ9/8bkBwUSp5XjVtFDdYETkhA50muLykdP2gAwoC5QgAMSD
	 YiF1X6WhgZ61UtEN/D3pDu5I4/g/VQ6zPDCW/ikUtuprxPsX/4lbtqclyOCB85kluT4NL
	 QDC8oqHpLRz2He7UGpDAC/YXMjHigok532hvBkfpPY2ZYqW97hOkcOSczsWpyeYZcbXfE
	 VmTCl2pb9Wk+Pd2J7mJh+KxpVIy2867nKiF0f4mS8vunO90tY+PNQdeDg4Sv2ibFlzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JOlPorTP;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B398606A31F
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 06:44:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B398606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JOlPorTP
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1d6231bbce7so1669032c88.0
        for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 22:44:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798613054; x=1799217854; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5ZoPBskJupb0AL/6XPPjxp/f0p8IjNWi44Va1E1/syc=;
        b=JOlPorTPXtDk8vnI67owmNiz7/MbEUMQD1a26R/INFYZ0rsIp00oonzl4LT5zF4XFT
         yH/FsOEaokSSDnljEKsl4NtmzJabb3lrnMiCR7iY3qNa6esmV8lUFwwQVUsJKYOrwtyH
         X0K3ncCC06oJf1urT7QKNo0SIVPblHMQyL8DkZswf6FAijLnDvpLJ/tCs30cH+NVDEwn
         ejLMvvW1x8h6S9S0DjLaHpN5bYF9FbBwKfWgz4R2qFzK4y+gwPPMyb5CaD5nKpyXp0dI
         RUq98UCQ/l/Vo/UQzKOD+wE2muECUD8l50hvcqpm9VcF9T/ZYYHgjR2gymsUFxaafphj
         PISw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798613054; x=1799217854;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5ZoPBskJupb0AL/6XPPjxp/f0p8IjNWi44Va1E1/syc=;
        b=ReZL2qrd8OM9s2Ah41ti1qBpQfWbFzBCi+eq0c8SykrzTiQPYxPS2ydDwoUzs4JYjg
         jeG1BWh9ea3cL/gyOKYfdCP7xaPgO5rQNv6rv9Jl9GcBPG6XW8tqlcELz0yyx8Vb69ZR
         O2jIhBjc6VsUpoDL8dKlVtWL9clDVjqTN01qwp1qg/Gsw+7D5ZLj8fkGEP+X8l+Mug28
         ExhM9JdogeNAQbZmAq/hvbLcYq8nw7rZRShko/2UBRXzKfFpDHrjtE3I8UYS5XLSR++r
         Q2GuC/ak1fz45jaMNoU2ximAJLJgBApZaAlkdIngSwKgWS4w0DayjgZ8bMw8NyiZILAz
         2kCQ==
X-Forwarded-Encrypted: i=1; AL+hErGR8YENhcnV8ytX5ji7IGduGr8juMm8MNuHIyLdeW4/IWhA897yErMkKuscmQOP3wqIurfttL8TUeA=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3n7boOZ7tcaPFh95QD81vIu5RPDa5R8eODR/2AuS6G/a5tnbX
	sQSX5XLP384BLlY69HLpWWBbyyJieEyZvw1+8TwPRjwZZZfHXPApT0CW
X-Gm-Gg: AZFdTZcV7oN+6Zhaqt/dDDeMdyTjhAR46ykUAksTn1CT3n9Ggk2g74Y6TTJ7GGNEv+u
	sT4zwCbtJ/CDBxV8kynasIMOrPE1G2MCe5ogNdMPcs4o84YSemwIeX8Skd02m8sUWAk4V2jwEEG
	iQlz5AIqS4wdrQGSSIorYupMXA0UWRawjWNpusSnHUnWYrU2gWORZhu5gtKgidYdfjAnyAfU1yy
	PHHRqC8AqgzMImlc+NstAsb85Yn94dIpGIXHSJOoqfwj/apBQRu48CtVi1u0DyxoG7+Izze0/qX
	G8S6RM0NVImoecahFozlbt/JrzrDJvDi+cw75T9C0pkCzm92JmYbkRfjHRH/dS1rW6It8PpvGrW
	Nxsi+tfPoc5MSnuIA/znWjFAOsaCv14GQ3Zrgjc5y/9oTHF6RinUNNH+1sQ7MsswEeQ9s4k5qwF
	FmmN9wpmZnzN8vETl/mUuU74uYFfVZl7Innis1obhQYXSu36RgYcAHTOi6SJilTf62gYmBCWyM3
	ZKLVXgOmo0aM7VgBpvC4MwUE9scAeQBQL1Gnaere8tmNxxc5fcPSU7Sy7l/SAsxA1Sn5t9zs6bM
	otV6FBw0Vafnfjme2AJdqN8k2LG/JfT6iBSRNRRpzdMamIUTd/aNROO6wbBM1RxoyxwBnA==
X-Received: by 2002:a05:7022:ea32:b0:1b6:2693:9d05 with SMTP id a92af1059eb24-1c9b7db2b2fmr33908981c88.16.1798613054053;
        Tue, 29 Dec 2026 22:44:14 -0800 (PST)
Received: from stephen.localdomain ([107.151.139.137])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm97317617c88.6.2026.12.29.22.44.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:44:13 -0800 (PST)
Date: Wed, 30 Dec 2026 14:44:05 +0800
From: Stephen Eta Zhou <stephen.eta.zhou@gmail.com>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>
Subject: Re: [PATCH] usb: dwc3: gadget: Check for EP0 enable failures
Message-ID: <azSoNZt72ldXC0cm@stephen.localdomain>
References: <20261209075005.1597795-1-stephen.eta.zhou@gmail.com>
 <ayXAgQRc02LsjWFR@vbox>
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
In-Reply-To: <ayXAgQRc02LsjWFR@vbox>

Hi Thinh,

Thanks for your feedback.

On 26/12/18 23:47, Thinh Nguyen wrote:
> What was the failure? Which command failed? What's the error code?
> Please also share how you reproduced the failure and provide details of
> your platform.
I ran into this issue on a Rockchip RV1126B board running the Linux
6.1 kernel from Rockchip SDK.

I just had the board connected to my Windows PC via TYPE-C for ADB
and RNDIS debugging when I ran into this issue.

I've been looking into this for a while now, and I suspect it might
be related to the board's hardware design. Things got a lot better
after I removed the TVS diode from the board. I still hit this issue
occasionally, but it's pretty rare now. I haven't found a way to
reproduce it reliably yet.

Here's what I got in dmesg when it happened:
[    6.350141] file system registered
[    6.350346] read descriptors
[    6.350358] read strings
[    6.353415] dwc3 21500000.usb: failed to enable ep0out

At this point, my PC couldn't enumerate the device, and Windows
popped up a "USB device not recognized" notification.

I checked the register values while the device was in this state:
DCTL=0x80f00000
DSTS=0x000d6860
DALEPENA=0x00000000

From the register values, DCTL.RUN_STOP was set and DSTS.DEVCTRLHLT
was clear, but neither EP0 OUT nor EP0 IN was enabled.

I also checked DEPCMD(0), which was 0x00000001 at the time.

Looking at the EP enable path, I suspect the driver may have timed
out in dwc3_send_gadget_ep_cmd() while polling for the CMDACT bit
to clear after issuing the SETEPCONFIG command.

I then tried a soft disconnect and reconnect via the UDC
soft_connect attribute, and that got it working again:
echo disconnect > "/sys/class/udc/21500000.usb/soft_connect"
echo connect > "/sys/class/udc/21500000.usb/soft_connect"
[  743.307643] dwc3 21500000.usb: device reset
[  743.355907] android_work: sent uevent USB_STATE=CONNECTED
[  743.384886] android_work: sent uevent USB_STATE=CONFIGURED

Windows was able to enumerate the device again without having to
reboot the board.

I checked the register values again after the reconnect:
DCTL=0x80f00000
DSTS=0x00832690
DALEPENA=0x000000bf

> These commands should not fail normally. If they do, there's an
> underlying issue that we should look into. Recovery is not trivial, nor
> can it simply be done from upper layer either.
Would it make sense to propagate the error if
__dwc3_gadget_start() fails?

If it turns out to be a board-specific HW issue, we could also
look into a workaround in our firmware.

Thanks,
Stephen
