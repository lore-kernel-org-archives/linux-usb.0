Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.3.242.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797670822;
	b=zSfYdEQvME+ZfAcBRaL6awBx4xnFjQol/ijn+TfptFEqNBC5jtI2l3Uoj52F07nQwAKx
	 tDQnLyyTIL040KxyAiLhbbFTVnOD9UL4P512hm9t+Lv7DplXrPDqSrSc/5+0NaAgB9Bu3
	 OKhkvK6aULu5LqZVZEze8OKsLJNLGxcHCuNQ4TGuljoiqUE7OO7zoRxb4ZA9rm118QjZg
	 2Fi2BeV0VgE3vIyJ5NB2Uz809ez968EkgYt1+zPpzpaGPMY8tWVifXYETwbxnSvhbAdPf
	 nF6SMPyrVpS1BCIr+ZYCLueO70zGS3gRWqMaBuGgecxjFUJyzfD0hC02BYIRz5WsafQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797670822;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-CO-INDEX;
	bh=BijEKMWLOKMP79m70vbP+zRKGeiMmrLXx04KghGEDak=;
	b=MmXnFnh34qUvZbgNDFeKLCy1LN9Aw3V9+OPZllaNCog4GAqM00PHrlrPl7fqvUa7Rd5V
	 4zULXzqI9Idi0yCsGlzjfjoLesBB5DoFPd+ztFO2V6X9M+8rXZLpVJufNrh2TMN+FmLTA
	 fzERUWcdiXn2lzZfZyXNwToTFlH0YMPtMzxFELqx1OTQaAbkD0fzIng+g+WOyTg9RiWhi
	 itk0Nj0NkoJl1+OqssVyFVUhc6puY8ds/cXhMEBhaYMceSVJCLLe7lokYWeVchPFaaab1
	 dZT9CeEdm7SwQ9f+TpPKlc+JMfNT75KSJQmZlwUIsApKThRr5UKZsjpnNnECaowa7zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=krc.cc;
	spf=pass smtp.mailfrom=krc.cc;
	dkim=pass header.d=krc.cc header.i=christoph@krc.cc header.a=rsa-sha256 header.s=20250425-j9c1 header.b=O9Nmn2dx;
	arc=none smtp.remote-ip=212.3.242.97
Received: from mailout-l3b-97.contactoffice.com (mailout-l3b-97.contactoffice.com [212.3.242.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D21A606A331
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 09:00:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D21A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=krc.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=krc.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=krc.cc header.i=christoph@krc.cc header.a=rsa-sha256 header.s=20250425-j9c1 header.b=O9Nmn2dx
Received: from smtpauth1.co-bxl (smtpauth1.co-bxl [10.2.0.15])
	by mailout-l3b-97.contactoffice.com (Postfix) with ESMTP id ADC94EA6;
	Sat, 19 Dec 2026 10:00:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1797670815;
	s=20250425-j9c1; d=krc.cc; i=christoph@krc.cc;
	h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID;
	bh=BijEKMWLOKMP79m70vbP+zRKGeiMmrLXx04KghGEDak=;
	b=O9Nmn2dxbet/2/qWPNZXTbUrmxJybiVi1preRaLiBMl0cEuxzdXvCN5GRVJdmut4
	5sT9Nz5379Tx7TQCU0nxolQ+gikX3doBJVxOCLleQOiGCB05o5Vgspuy6ZnAjN9ZwZW
	+bXfd+CBvvFMQp4lJqV0uyrF5PCSHaYKvfLzv+5HXJc5LCb6rs+o7JtZE5mygWThQzT
	TSpqXS5OTHXs/2b4o5V/8YZfahdt11C2Zxu5wKGdaycUICSF1eM8/ofZ/zPiLPyCVkf
	fdrs9ODz0Ve4hxik0w3FDl5agmnvhp/lTvItb5x7jldD6B2YjQOq6r9SqdKVCAjtIJr
	Y9whM7F2Qg==
Received: by smtp.mailfence.com with ESMTPSA ; Sat, 19 Dec 2026 10:00:14 +0100 (CET)
Message-ID: <ab538216-9173-46d1-ad5d-62bd7c4fe626@krc.cc>
Date: Sat, 19 Dec 2026 10:00:15 +0100 (CET)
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
Subject: Re: [REGRESSION] xhci: UVC webcam broken on AMD 800-series chipset
 since "usb: pci-quirks: always assert xHCI OS ownership"
To: Michal Pecio <michal.pecio@gmail.com>
Cc: linux-usb@vger.kernel.org, regressions@lists.linux.dev,
 Rishabh Jain <rishabh.jain1198@gmail.com>,
 Mathias Nyman <mathias.nyman@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
References: <caba4f94-7995-4e11-898a-f282c76cda21@krc.cc>
 <20261219092256.35e07fe7.michal.pecio@gmail.com>
Content-Language: en-US
From: Christoph Krc <christoph@krc.cc>
In-Reply-To: <20261219092256.35e07fe7.michal.pecio@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CO-INDEX: l/vWyKAjc4gPr5Ji4SL0ovMgBinEnkE8TQJQ8cz04Qk=

Hi Michal,

thanks for looking into this.

No debug patch was applied. The USBLEGSUP values were read from the
standard debugfs file (reg-ext-legsup:00), the trace was taken with the
regular xhci-hcd tracepoints.

I have not tested a revert, I couldn't get a self-built kernel to boot
with Secure Boot. The evidence is from Fedora kernels only: 7.3.6 works,
7.3.7 fails, and 555040535119 is the only xHCI change between them that
applies to this hardware. I'm happy to test a Fedora scratch build with
the revert if someone can provide one.

Low-bandwidth modes on the bad kernel (7.3.9, 5 Gbps link, chipset xHCI):
- YUYV 160x120, 640x480: OK
- YUYV 1280x720: fails
- MJPEG 160x120, 640x480: OK
- MJPEG 1280x720, 1920x1080: fails
On 7.3.6 all of these work, up to MJPEG 3840x2160.

Regards,
Christoph Krc

Am 19.12.26 um 09:22 schrieb Michal Pecio:
> Hi,
> 
> Thanks for the report. It seems you have applied some debug patch to
> study the effects of 555040535119, have you also tried reverting it?
> That's the usual way to be 100% sure which commit is to blame.
> 
> It's incredibly weird that this would happen, but we have already
> received a similar report so it must be possible somehow.
> 
> And the symptoms look like a known bug that was always present on some
> machines with older AMD chipsets. Could you check if low-bandwidth
> video modes (minimum resolution, compression if available) still work
> even on the "bad" kernel?
> 
> Regards,
> Michal

