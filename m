Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797791812;
	b=RG+U285Bsr/I7Oc9YMNm8hyhkQJGQ5fLi6WRRuPtm6Tn4KpWvrjoBj/WTDMnIjJKPDbI
	 HOueV2Si5b0KQYnxR77lSuRRsWFVR1EZN1jbZVl1yPJulWlhVXxwj+ob56C7c/5M7ZUYC
	 Q7NIgsrkurNxv0ClYswwkCZh70AAUdrBJFFdDqprwkD5irAXlV77ONsBkLMkzYVIbczDe
	 3dtin6appqlwIJXnZAOM4+w/OyeCM2inkzJAT5qQag7w8bUTyh6T7J7x8Hv6IP/Ge6D8w
	 bLCTatAYXDlxawieS4mJCSmDupbDzbpPkIGnofO343BdxbeKLgPw23d2sL6ggKpg+Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797791812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=h4UezYVmagTyl62Sp+mdQfDKQAlRbJG5mt3VnZls13Y=;
	b=Eu0P6iTdGy7qhOTCNijO9k2wBGabBCay4qUrsh9G0RxZ5BZ1xEkYT16tfpJwK5MvV7jX
	 QwougFmB1fCE6Rbzlr8aZZr3bN89M6OzsyjyfrexS6d9Z1yBs1hOVwzBcC2SflyYSF2tV
	 j7uy+K0EtM2R/rD1GjvYoEUpRczlN4Nvod++yHsbMIQ+rwFLj9duZ5qJDn+sZx8z3L2v6
	 l51vPWR9tAkZ6WtTUKgaxMOQMj8QehTR+W7qNXgPhhzBRtj69WyE8pvc0JZ7ruI4Co9CB
	 I+Z+fmFR+OMW2aY6QVOef+lPhcKInzSYx/NoY5RiXOz8rUgnLbmePEEireiuD98BUkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KkD7+gow;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF897606A31A
	for <linux-usb@vger.kernel.org>; Sun, 20 Dec 2026 18:36:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF897606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KkD7+gow
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so30528605e9.3
        for <linux-usb@vger.kernel.org>; Sun, 20 Dec 2026 10:36:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797791810; x=1798396610; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=h4UezYVmagTyl62Sp+mdQfDKQAlRbJG5mt3VnZls13Y=;
        b=KkD7+gow/vKzgF5euasjAaDkpPxYhpVlSVBVMI8P8mTwZj7Gd7Jo4oJCeYJe4FSr+6
         GZNHxRWaFRgszIU7sQ4xssTQogAw7IhCrdNlsuSS5vrV3twNV/cuBi3a8f8EOGop4rfA
         YgzhItt80ZJH+4DelZqG2AhO2Gor77YIL7zrV+mc0gUphWP5J2AzXUOc0xCSXrKQdgD7
         RFJzI6IOhaSX2BNzOmlKnHK+9GcDzzLJFI0UlLGwDkU+adVmOavn8ZYBqblmfX1IU665
         0d+W/cMAwT3hDa53WMWhDFsNR2aWlnSUIZTgIzuRWV9p1wBXIZTLB+QNancCzswSCNV0
         Egag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797791810; x=1798396610;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h4UezYVmagTyl62Sp+mdQfDKQAlRbJG5mt3VnZls13Y=;
        b=d+3VHH/5hhInuv5QbxWCp5MYum/8YibD4JVVn06Cwq2w5bE+qBhPENJPBLl/uQilFC
         7c15IP/N07Oir4CDK+kQJL0TufXiiW0uVQPozUmfuuNf3gRzVgNNVCJ0m+Mn5EvjEVgH
         3gc1X52iOlMittJK7/Ulk4Uqhq0uF+EfWve7XZwBfTVcw3TGwUBbdmUJEex+BAUvy9M/
         dg8uZLG1FhRSmZPnX1OFE6c6xlLPR4AKv6MVZeTcLd3/jE6dhIfm9Yq2/oCYVIBtS/ir
         5Jl5N1VAMFbZC6qfi9VBlTnH9msCGAfX7YUC3itPG4o2oOHtNp0UT32EXxwYuKaXFYkO
         4+6A==
X-Forwarded-Encrypted: i=1; AL+hErG79la6QRJ0oGkKvw5/LihN6G5NGE5G3Fl0W4sS18uPiCYU5hvX1CYJAy32MwqHNuB3FRKkq19jKpI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZpn4YE6Mluvzujls9XxLGUzauR7zTH+W8ayaqGvLmkWxhPTaY
	ATSLH8GjrCv1XMbniypI7FXibKgwhWAjP1iueILXybX8yyCh0jSJQOTU
X-Gm-Gg: AZFdTZelJO0x86YgTQiMlZnYWKwReiNwVDiqQnne8IE5S75Ivpzi9C6YpfllRBCIfce
	DRY847Dt7lAPD/wsTr0+fZSFqODTpkeHUzoxKrT3sQ4lWtSEP0vrU9xRBnM9xBsTj0ZzQ0FpxWy
	EzVREqKCmTMm0mXyqCFhCco5SE6Bam1saO6LrXNUNUueF22TGEi1BQd6WGABUIRhxN7TzkXNC4Z
	0MgSoX17wHIIqqmVuCLzloC52gMbUuClxbLFwHSmUD9a7IBVU78lTYpT1QNefKa2NWF6SeLzFYU
	7l8mjJ1vl60rfrFSVJIQLLJ5NUuyzmyRiM4EnlFxTZXkkT4qvxU+RVxYsEzNb1r2lyMU7zM2mGk
	C7Ug3rjZ5RpMJ+nU/hXOIZPfGE2Bpm0HdXI63It0eKPk0v1aisKKRTnh0pf1wRlnplasPtKbqPg
	UDH2z8kO3pqWtdKSUIpSmnq5c1CqYGh5okkiFaBLBiuM/X/uZ1NxrYTxD3ma193ClUd8fEellzj
	+U388c5n6buCy2RfURpJunZ+fQXemeMZzeEeir/rwIKQ34HN3hfupicQOZkN8Swo8o9BtRIM7qG
	wjKFVttJnwezMseM3qqYN/5RvjdyFCzcDglhfovkvdGZhROHIlGVBeNF7jb46CY=
X-Received: by 2002:a05:600c:6216:b0:4bd:9759:e0d with SMTP id 5b1f17b1804b1-4bdb254e0cemr83487885e9.16.1797791810146;
        Sun, 20 Dec 2026 10:36:50 -0800 (PST)
Received: from foxbook (bfi180.neoplus.adsl.tpnet.pl. [83.28.46.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cce828sm12625188f8f.45.2026.12.20.10.36.49
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Sun, 20 Dec 2026 10:36:49 -0800 (PST)
Date: Sun, 20 Dec 2026 19:36:53 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Mario Limonciello <superm1@kernel.org>
Cc: Hee-Suk Kim <hskim@dilluti0n.com>, Augusto Caringi
 <acaringi@redhat.com>, linux-usb@vger.kernel.org,
 mathias.nyman@linux.intel.com, rishabh.jain1198@gmail.com,
 gregkh@linuxfoundation.org, philipp.plocke@delta4.net
Subject: Re: [REGRESSION] xhci: poweroff warm-reboots on AMD B550/Cezanne
 since "usb: pci-quirks: always assert xHCI OS ownership"
Message-ID: <20261220193653.54ee1ecd.michal.pecio@gmail.com>
In-Reply-To: <70684c8a-f671-4088-b92f-cdaf54cf1468@kernel.org>
References: <274036b0-4913-4082-a548-da9d9289ef1a@delta4.net>
	<20261211194613.1558106-1-acaringi@redhat.com>
	<e40869c6-cc42-4175-983e-79527f888f82@kernel.org>
	<87mrq0orkr.fsf@dilluti0n.com>
	<70684c8a-f671-4088-b92f-cdaf54cf1468@kernel.org>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sun, 20 Dec 2026 11:15:55 -0600, Mario Limonciello wrote:
> I guess based on this finding really what we need when we take this
> back is these 4 things:
> 
> 1. Bring back 555040535119
> 2. Fold in my change to disable SMIs while negotiating.
> 3. Some sort of change to adjust PCI behavior at shutdown (runtime PM 
>    ref counting or S4 at S5 series)
> 4. A ton of testing for all involved parties that reported
>    regressions along this series and that the original patch helped.

Please don't forget 5 :)

Get somebody at AMD to investigate why setting OS Owned causes PROM21
to exhibit the USB3 isochronous bug which plagues prior generations,
but otherwise seems fixed in (at least some specimens of) PROM21: 

https://lore.kernel.org/linux-usb/815d1767-a111-4813-b01d-d0e662b3ca37@delta4.net/T/#me7fa0b2beede93085301cf9ac3b7064aa9aa7077
https://lore.kernel.org/linux-usb/caba4f94-7995-4e11-898a-f282c76cda21@krc.cc/T/

Setting this bit clearly has some unintended side effects on internal
operation of the HC, either by breaking things or undoing workarounds
for known HW bugs previously applied by BIOS. It's very unclear how
deep the rabbit hole goes and what else might break.

We *do* know a workaround for the UVC problem which works on B350 and
will likely work on PROM21 as well, but see above - it's crazy.

And it is happening on systems where no SMIs are requested through
USBLEGCTLSTS, so clearing this register is unlikely to help.

Regards,
Michal
