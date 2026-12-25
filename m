Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798213208;
	b=IBxvOvsI/RQdeDEITEUo7kQTc4d0dfhQ+Y/cNTG0pMWPSMoDcWXoGMLm1iNJjvgiqUbs
	 t2+16AS89cC3hS1M840smR9S0AFoC8MeHEY6AGa5tsWkCIHDevgu5+fbb3dYuBwi106i7
	 JW76rBHGtKw4OSyX4WG+zWCPFSj7JXMlacbU/qCeGn61dQWA09DmfXvI2Olh0Shcrascj
	 mzvpnkz85KQV9gCF7wHtQUOyobr+vlDu46nIrffhvkdtGzTJ+28Ho/rDpk5s8UDSvAM5u
	 7L1Ngv4ePcHW/LFkswhvB7nQd1yeaDC9wtr8nYaTUe+XdLtHz1GT5m2x2VticSkgsYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798213208;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ok5X9aheP9FMKqoZMRbyXTYqgehjWWflMXol1gsgjTA=;
	b=wk09LmAzpeeKfbLEdy91y2tJRjwAfivF3Ds5gUWx5QxSBjZWbVkjIqjGeghM2r/74sv3
	 kr+jeSl3ui+iwZ5Whs61aIlt8qpJ0agZI1mnXC1X7k8mIueXNk00lCG3dZVxCCZpa2HEI
	 7BfcahMORkxnqUCMe7h2h8SEsV3Gmd08clMFFIrGg2Q4VIqZHSqGM3SA3LStP+oy+A5LJ
	 qhpTab230llVFEa9bQxevVWcFGIb9UFRtMI2A4y5CKRoWXR0QPkjmJ2uBMpT/236lZAQc
	 b87RVT87r+vRC5oX+CMskMeoAunBfld1hwmpHlwJ3DfwP3MZjGTN1LNilqfoVNh75EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OpQ8vVa2;
	arc=none smtp.remote-ip=91.218.175.180
Received: from out-180.mta0.migadu.com (out-180.mta0.migadu.com [91.218.175.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B47F606A31A
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 15:40:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B47F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OpQ8vVa2
X-Envelope-To: linux-usb@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=BgERqmvDOxFY3zB/GKs8PL0Ciyvj6iLkmieRQ++7s/s=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798213204; v=1; x=1798818004;
 b=OpQ8vVa2OzE5UpXSr7ogD1w6O7RkQTit+rW4krFn/vcGgrEV2zUUY8yUgC5vugzuJznLKvya
 PEt7uqB+La368PDQjLRskER60YU2UPkU3bwRBtcSJpO/URt9OGW9cKRujLk0BtGt38vlFYQ5Y9o
 DBvA+CrtaQgcKuHtjHTw5rcY=
X-Envelope-To: linux-usb@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 78329bb956658331;
	Fri, 25 Dec 2026 15:40:03 +0000
X-Mizu-Trace-ID: 78329bb956658331
X-Migadu-Flow: FLOW_OUT
Date: Fri, 25 Dec 2026 23:39:51 +0800
From: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
To: Alan Stern <stern@rowland.harvard.edu>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	linux-usb@vger.kernel.org, Ching-Chun Huang <jserv@ccns.ncku.edu.tw>, 
	Chia-Ping Tsai <chia7712@gmail.com>, yphbchou0911@gmail.com
Subject: Re: [PATCH 0/2] USB: Fix resume of SanDisk U3 Cruzer Micro
Message-ID: <20261225233848.28d2@ccyhp.duckdns.org>
References: <20261224173342.14067-1-cheng-yang.chou@linux.dev>
 <b9ec8b3f-6836-47b2-9c85-d1712a7e44c3@rowland.harvard.edu>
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
In-Reply-To: <b9ec8b3f-6836-47b2-9c85-d1712a7e44c3@rowland.harvard.edu>

Hi Alan,

On Thu, Dec 24, 2026 at 03:36:12PM -0500, Alan Stern wrote:
> On Fri, Dec 25, 2026 at 01:33:27AM +0800, Cheng-Yang Chou wrote:
> > On a RPi 5, my SanDisk U3 Cruzer Micro (0781:5406) fails to resume and
> > comes back as a new device:
> > 
> >   usb 2-1: PM: failed to resume async: error -5
> >   usb 2-1: USB disconnect, device number 2
> >   usb 2-1: new high-speed USB device number 3 using xhci-hcd
> 
> Does the device behave the same way when it is connected to a Linux PC 
> rather than a Raspberry Pi?

I only have the RPi 5 right now, so I can't tell yet.

The stick also returns 1 byte for GET_STATUS(device) w/o a suspend, 
while other control transfers on the same port are complete. That points
to the stick, but I will test it on a PC when I can get one.

-- 
Cheers,
Cheng-Yang
