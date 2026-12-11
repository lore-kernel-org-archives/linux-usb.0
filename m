Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797027137;
	b=1H7xC45ysfluDA9AzH6LNrwTrnswnugs9+Do35tRp5Th/WKiwqCmCa5XAYlt9ySQ/CXw
	 Q4tQ1TjRzRNzrIIziKBDcHYAgKSA6RkM9HpAQJprUM6fbYGdhbPh3anS4CNqLT/XVkqhH
	 Ft8zaQcm32Q1zznC12GKb5P9Cpfd7SN+1JFXoyT5NQVUH3d9o3Le2h+PnxOwIAwK2uspp
	 YVMMqJIVSxkkBgXhXoFYWVRWElo/pFlfGGs7GvR8bpxo65vJq6BC/yUdlHEQcgcVOetU4
	 +iqX4dRB56JEghb7sgGlkQeoeMjgkk+4gWAJD+e195orgnCeMn7e5aUJiernZ/YdGNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=CJxbF0bNUBVN5qYeGL8oaCEF/HGf3hi9AW7wVwqcpVo=;
	b=YwvpK/zDS2vzwRGgNBfK7zslrBjNrXBikrhXsVorCDLfjZyZddrIfnPAOo0CDHStYeGE
	 D5HPaCVFAf+qoOkYIYjh1BJkNCJCd5D83VucdCkAjg8Gb2gt5DkYcS7J543DbuJRht+jb
	 5fh7f79jW2/PNEWwYiMj7lkqyPy90moDKjBVNpHIP+qV5vad4nN7Uw5IWnUESh0Ec3PHT
	 mTMU7ie8tF3hRVHZ8jKsSVuVirmE2GNR6xPwOGrQDhmVnzZ7XWV3wk9QNTb0Y+VeL8LiB
	 WCSokOHLv3fJoPUK/eRItuEImqKMU8OXVS/c682iu1qkHkubuLF9/yLnCqIcKconp1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nbJMOK2U;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6485606A31A
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 22:12:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6485606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nbJMOK2U
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so13412305e9.2
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 14:12:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797027135; x=1797631935; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CJxbF0bNUBVN5qYeGL8oaCEF/HGf3hi9AW7wVwqcpVo=;
        b=nbJMOK2UxIaoVqz5qGxEleO87++K3VQbpe/FBGHwC6Ys1zcEFGpLb427M/ZbABhNb3
         L0d4X1Mdhq1QhJdzdpJuvF2aqRg+r/tC0MRzWR9HsEpxbxFxGNKFmSA8C/C9Qj5AnDLJ
         aSywHIGDk1/C8tCd5Zm16XmqYxGq0b/sKgPa4DM/pGV+j5f4pKiVhTnxfG6MzqDhx8EE
         +V/FiSBoEeYSVUCNfwRSqpslC+oPcAmEMD1PsQxm/LFxool+8aGpSY8Hefc9KXElaIoF
         MGeAq6LwmhXzX+tPVadJad+GRH03hoCTka9CVGtGKkmPcCPCXg87UcHbS9u9L+8UpR+S
         D7RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797027135; x=1797631935;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CJxbF0bNUBVN5qYeGL8oaCEF/HGf3hi9AW7wVwqcpVo=;
        b=nJT/SLqHEXtvYVKR0lfP2nWehLUAWSExBsMCkNawZ2MCoSPKWGoT65gXy7mQIUmNoa
         qdrPPq65KZ14X1RS/fx7SDPUCk4CklJdX9JEU9pz2dmdzuqIHXFR+2B+MZ/j5OarBmWJ
         qDfNkS3gx5oCR5OnJNLN2kvR38P+ozxggK16sPOgna1EFolq7+Tgd+OTwVl05LrOeDwp
         roo6P8OOtjsAkjK1KV+8y/VUUKL3lanNocXurYs7d4B1O8q0l5uarYXbOc/l6d2NAKX2
         kmMHW5D8PM2DQob5FhWTTPidY4xXTuocU966jBMUqenb+k65RB2niRqZDghjmzKyqlCE
         Xl4Q==
X-Forwarded-Encrypted: i=1; AL+hErEwW2bO6yG7Pso/mHfPDOsI7QMyn7rP7xful8jUX9ShjzMlTSPRowGkMhYNMSLwVlYRSN+e3My86IA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+MQs0/tYqiiKnlCFHrGEroSt8Pz4KId2c/OkTeIEAWFAfRsE/W
	unFeTEFEHQjR5vDWyMEkdWmt4RUZUseO7A1htIXGJ0izuzmBErNllmEz3oS1Tg==
X-Gm-Gg: AZFdTZcbRNS5yGfwog+/GWuQhQEsSdie5vwdFQuHqAUmADQauFG5P/VwNIBTTzi8WsM
	VlEHMIHrezIQmMxO8EuLcD9h3z2DZX11lK7YPXaN+bxUyDI7D7NAa+k0BEw66gAfEJ2sfjTVL/q
	9HkNKPGsfpN9bBOoFLsLQhbqtNQO5iNyhFPYjR8NXY0n4KqGfhVXYg7UkqazQLBNPW6I+BVNPLh
	SaneGdcyRgKGTJroYZRn2K/AiC9JN4HZkXKq033CByGVzTnR//zTkbKSbmHGwwoA+K0+EyFGKdn
	9iC+B9w08hRsdY+/MxnQqw28EsgwXvYlxgJwkwQXaAyFw9T8uxxubgggetFHpHmEoqJXdJBQc6h
	Jr5zYSjFDxoktklZqF0KBxjsNqIFmzxYCTSy6xzA6Qe/qsTrP9YQOTUKDsflZEpPKew36PZFsrI
	7FOiLkYdYqFALsMdl6GhVvvs/ZWYedVYT/MDmmwP3dAGB036T4JEmrQCK2IFq/fclKPRH3PqTlY
	P2eXhhv16tAmYKjmzfOuPyEK+CQIBnGvhufrj59ysqn4f4D1lNDOTijSMy3mLd1/2vdLMJmc/y8
	C7gaAosrj+Eukh8Xuo00xQLd+w7bW8I/ZJ8rmcq1QndRwO+1M77TB6QRZTXP
X-Received: by 2002:a05:600d:82c6:b0:4bc:309e:7353 with SMTP id 5b1f17b1804b1-4bc309e75a6mr30369065e9.8.1797027135120;
        Fri, 11 Dec 2026 14:12:15 -0800 (PST)
Received: from foxbook (bfi64.neoplus.adsl.tpnet.pl. [83.28.46.64])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a3ca90sm63066465e9.0.2026.12.11.14.12.14
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Fri, 11 Dec 2026 14:12:14 -0800 (PST)
Date: Fri, 11 Dec 2026 23:12:25 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Antoine Leung <leungantoine@gmail.com>
Cc: Mathias Nyman <mathias.nyman@intel.com>, linux-usb@vger.kernel.org,
 stable@vger.kernel.org, regressions@lists.linux.dev, Mario Limonciello
 <superm1@kernel.org>
Subject: Re: [REGRESSION] Sony VAIO SVP13215PXB hangs at xHCI handoff on
 6.18.67
Message-ID: <20261211231225.5c512aff.michal.pecio@gmail.com>
In-Reply-To: <CALwWL8V4ttU5127i8RnjnFcP9dAgSCFrEL1462pHq_P4nf8TRw@mail.gmail.com>
References: <CALwWL8V4ttU5127i8RnjnFcP9dAgSCFrEL1462pHq_P4nf8TRw@mail.gmail.com>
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

On Fri, 11 Dec 2026 02:50:19 -0500, Antoine Leung wrote:
> Hi,
> 
> A Sony VAIO Pro 13 (SVP13215PXB) hangs during a cold boot from its
> internal SSD with Arch 6.18.67-1-lts. Arch 6.18.65-1-lts cold-boots
> on the same machine.
> 
>   BIOS          AMI R1021V7 (2013-08-08), x86-64 UEFI
>   USB           0000:00:14.0 Intel 8 Series xHCI [8086:9c31] rev 04
>   Subsystem     Sony [104d:90b6]
> 
> Both LTS boot entries used systemd-boot, separate kernel and initramfs
> images, and the same kernel arguments. Both initramfs images were built
> without the mkinitcpio kms hook. The trace arguments were
> 
>   ignore_loglevel efi=debug earlycon=efifb initcall_debug keep_bootcon
> 
> On 6.18.67 the screen stopped at these lines, before mounting root.
> 
>   [23.147164] calling  pci_apply_final_quirks+0x0/0x140 @ 1
>   [23.167759] pci 0000:00:14.0: calling  quirk_usb_early_handoff+0x0/0x7a0 @ 1
> 
> On 6.18.65 the saved kernel log shows the same PCI fixup returning and
> xHCI registering its buses. The machine then reaches login.
> 
>   [53.059351] pci 0000:00:14.0: calling  quirk_usb_early_handoff+0x0/0x7f0 @ 1
>   [53.060053] initcall pci_apply_final_quirks+0x0/0x140 returned 0
> after 103361 usecs
>   [53.072092] xhci_hcd 0000:00:14.0: new USB bus registered, assigned
> bus number 2
> 
> Arch 7.3.8-arch1-1 also hangs with separate kernel and initramfs files.
> Arch 7.3.6-arch1-2 boots the same SSD. The trace above is from LTS.
> 
> The suspect is upstream commit 555040535119 ("usb: pci-quirks: always
> assert xHCI OS ownership"), backported to 6.18.66 as fc92d5c22a91 and
> 7.3.7 as 2d181665cbb9.

Hi,

That's very likely the case and it seems to be happening on other
machines too.

> The evidence so far is from the released Arch kernels. A single-
> commit revert would help confirm the cause.

No doubt about it :)

But the culprit is almost guaranteed to be this commit. If you can test
kernel patches, you could try the workaround proposed here:

https://lore.kernel.org/linux-usb/e40869c6-cc42-4175-983e-79527f888f82@kernel.org/

If this (or something else) doesn't work for you and others, I guess
555040535119 will end up on the chopping block...

Regards,
Michal
