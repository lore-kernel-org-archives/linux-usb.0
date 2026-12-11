Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025165;
	b=XWxGpvIY4hRLck9RLZPOBZv67jMf+43q2UUR7QBy7Nx60wAhjfJXWHpU+faCcuTZg8PO
	 Uwfv5UfoPj05g+2DizoPa391UUvuXgyzWN5sfwqKcgAtDt1yq1DNTWWD/iMx5yX1lAM2u
	 cP+TfGHy8GlMHpdV6q3VCmvtBXsqwUlXPX87jGTesKz5f8tDnPQeSy7r3scIdvnYRx6h5
	 sUnJcqVe+Do2DzIqmiLIykd1jWC5KY2P+RwEmMBbh/pv9vUfujRUucRubNlH4obhX1MYn
	 8353DI09EEE3MMpvsBGddcLFm4yGI5JODmQRyVgdPiF1ScFpcD57y6yvvd7UroJxAEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=O//LPI3DDLuLyFjFoJuvCgMjuwlkLlQP9gQkTxlv8vk=;
	b=lBWnEQAPrSJGRNARFz+XBjKmVi7hQOsA23iLjYHByoEUj35/Px2GTjRzUE4YK+HoyNjT
	 mCWfMpbXJsqKhlB6EEq248dOg8ZOtsw+/pB1uulgMXUrUWKI2BSZZmNPT1cGagrSPD2Da
	 K9BmURVahV2I0GZv6LsZc/FNmVEl+LttVkKZa1Ib1znlksCDsogO9Ig/ZMij96R/ZwB60
	 hiC5G5EhCkYH1I6zzgb6gzTkz8WpOgut1RHE1al/YvCmLIwPjxe8bly8Kf4MPnnhxZeuu
	 wJkP9G1nBVmIyxabD/gmUW3m0Vp/FP8MWZ6D/5Dmi6JPBHJsQgJcDhB5dERlni6IcIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="T/QR3kjk";
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F82B606A31A
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 21:39:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F82B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T/QR3kjk
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-491971ac844so1075183f8f.2
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 13:39:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797025163; x=1797629963; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O//LPI3DDLuLyFjFoJuvCgMjuwlkLlQP9gQkTxlv8vk=;
        b=T/QR3kjk2oLia/bLClp4h/mlx2TJi15qwtSYod5YgcmJzQiBZyYbiV1PMZiH/jNCay
         JmJDudEUMkDgF24gTw4QAiypwpEmXmglKJzGqHdFl1OUGGDOxRU1hC/2txD8gs8eu3fL
         ucbQPIhqPmnKDs0kTsrU9nfKvzvWiS4FWm3xygXAwQasCnqaEsbxAXz5j8byQhnVXf+V
         IFjTS1IbRXcdR+jpsnW56+v5dxqlBxSQy43SIMcTotoHPnQjrqdfdl2i2U667fmZOCNY
         pJqNRA+0lB+UgfqeVYgyZsA4yXOmqY6kb9u/V2Ag2V5aEAWYksgebUQVb0WjwPiTsO0o
         mwZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797025163; x=1797629963;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O//LPI3DDLuLyFjFoJuvCgMjuwlkLlQP9gQkTxlv8vk=;
        b=BrY5nzpGHNGRh4qsfoz/DKWBOQ7B6orFNQJZpJkmAylfMlGa/LhgGbh9+XrJwvwsYL
         MyPMvtUMx2DPKtexDxVpTo/yacJdTqY4FOtHLS0isAIo6ugzDomzCqNpqMkUVKL8shBj
         k/y630NnR3kNm78468PzntZUYabqsb6opgnZ2Oy2SduaT+nX7vKIJ/YvQvNpf60xdXAq
         xPlXc0OAuDfdrzrKuYFJv1/v45yPnxj9hDCNJtIGiKUsscoCx3J/Q5/B11M/ta3+tAbS
         kkHN/KAjzpSYkOyF83Tu27SFYQsE28ju+dkQag3mAA3VdU8AgHIWp2FKNxXqUrmKFyFH
         xe1w==
X-Forwarded-Encrypted: i=1; AL+hErFLyGROV//vifC19qPsMrB9JRCNdYzGu8W5Vbqpfq1AUJthLhA4MaNGLq4dHGDCGFz45vExlHAN6j0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHcvh83c4L2U2TXiBnJ8lfEDEJ0IKCzdE7KtMnJG6dDvBxoCV0
	PJMEmo1SAv5c0zuuZIYIr3qX9SApq+Cpfb02OQkU2P/R7kQr60Fp7NBg
X-Gm-Gg: AZFdTZcRJ1AxcjGvrUuBUvbZVR3u0XmG4d+7IAjC8oIvFDfbSkSEbY7sIIiGZeuEoKG
	Dp3Sx1iZ799UkMwAqsciCBcd0lV7ElWP7gGWFEFaU7uEYGg72LVAnW/jQK/SAa24keCUgOwyS86
	CVDdDX8KrCf0wf01BIM6fGRqajxESgxTDvHuHGM2KNU/ZCUoOymAWTPwFct0yAE0+8mYBC18H0z
	hVOs5093DF3+YckqFN68+e5+JFwMyG+HjZNumhuhiotar7RmCpQXMQVuHft2sJB/JzLgzXWUXes
	+/TARjQ+Rygyq6AqZ4BrqUN7D225ChKGNbx3Nq/ZIsigtbreSH/uF6PTBQGJnDKnxS6dgTpI5e2
	awpmENwA8OmUEOGvhFpBCQrnKH6hUnim8J3I4acG79yOFwGCmFwTcfgjKJU7smISymcc5Y72d1F
	OjnqcQGMCmtrWv4MgLyyt7mUAZZ64/Cp4RZWVMUbT0KYwkwKZ/ey6wLaaEcQChE5EQaTrh8s8z1
	7Fl7EKEg2b4MujpmAg8EtHmcj9OfRyKz4TQmlIvUBgElQD51RxHvyPgR+JRygHaqNaihNY9O6Dd
	ijMPM1m7MaEQ/rD5wMl4pEu4KnhBcCWlVeYUz/4=
X-Received: by 2002:a05:6000:45ca:b0:4a7:7bec:e16d with SMTP id ffacd0b85a97d-4e33ddece5dmr5336169f8f.20.1797025163499;
        Fri, 11 Dec 2026 13:39:23 -0800 (PST)
Received: from foxbook (bfi64.neoplus.adsl.tpnet.pl. [83.28.46.64])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af751bsm7919074f8f.50.2026.12.11.13.39.21
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Fri, 11 Dec 2026 13:39:22 -0800 (PST)
Date: Fri, 11 Dec 2026 22:39:26 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Mario Limonciello <superm1@kernel.org>
Cc: Augusto Caringi <acaringi@redhat.com>, linux-usb@vger.kernel.org,
 mathias.nyman@linux.intel.com, rishabh.jain1198@gmail.com,
 gregkh@linuxfoundation.org, philipp.plocke@delta4.net
Subject: Re: [REGRESSION] xhci: poweroff warm-reboots on AMD B550/Cezanne
 since "usb: pci-quirks: always assert xHCI OS ownership"
Message-ID: <20261211223926.709a06ad.michal.pecio@gmail.com>
In-Reply-To: <e40869c6-cc42-4175-983e-79527f888f82@kernel.org>
References: <274036b0-4913-4082-a548-da9d9289ef1a@delta4.net>
	<20261211194613.1558106-1-acaringi@redhat.com>
	<e40869c6-cc42-4175-983e-79527f888f82@kernel.org>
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

On Fri, 11 Dec 2026 14:19:09 -0600, Mario Limonciello wrote:
> On 12/11/26 13:46, Augusto Caringi wrote:
> > Hi,
> > 
> > We are seeing a related but different symptom caused by the same commit
> > (555040535119) on AMD B350/Zen+ hardware: a hard boot freeze immediately
> > after the bootloader hands off to the kernel, rather than a warm reboot
> > on poweroff.
> > 
> > Affected hardware:
> >   - ASUS PRIME B350-PLUS (BIOS 6232, latest available), AMD Ryzen 3 3200G (Zen+/Picasso)
> >   - Also reported on ASUS PRIME B450-PLUS + Ryzen 2400G
> > 
> > Symptoms:
> >   - System freezes completely right after the bootloader; no kernel output at all
> >   - USB keyboard loses power at the freeze point
> >   - Alt+SysRq+B is unresponsive (consistent with the CPU being stuck in
> >     SMM, which masks NMIs)
> >   - Requires a hard reset to recover

Some Intel hardware hangs similarly:
https://lore.kernel.org/linux-usb/CALwWL8V4ttU5127i8RnjnFcP9dAgSCFrEL1462pHq_P4nf8TRw@mail.gmail.com/T/

> > Regression window: v7.3.6 (boots fine) -> v7.3.7 (freezes); confirmed
> > independently by multiple reporters on Fedora 44 and Fedora 45. Mainline
> > v7.4-rc5 is also affected.
> > 
> > Reverting 555040535119 fixes the boot freeze (confirmed via scratch build
> > on Fedora 45). Note that "XHCI Hand-off" was already enabled in the BIOS
> > on the affected B350-PLUS system, so that setting did not prevent the
> > issue. No newer BIOS firmware is available for the B350-PLUS.
> > 
> > Interestingly, on the B450-PLUS a BIOS update resolved the issue,
> > suggesting the SMM handler for xHCI ownership was fixed in newer firmware
> > -- but that path is unavailable to B350-PLUS owners.
> > 
> > Since the freeze occurs in quirk_usb_handoff_xhci() during boot (not at
> > shutdown), Michal's proposed xhci_shutdown() fix would not address this.
> > Combined with Philipp's finding that the xhci_shutdown() patch also does
> > not fix the B550 poweroff issue, we are planning to revert 555040535119
> > in Fedora. Do you have a different fix in mind upstream?
> > 
> > Red Hat Bugzilla reference: https://bugzilla.redhat.com/show_bug.cgi?id=2596433
> > 
> > Regards,
> > Augusto Caringi  
> 
> Can you see if this helps?
> 
> If it doesn't we might just want to revert and revisit this.

These is some merit to this patch; the kernel has always been disabling
those SMIs and that alone doesn't seem to have caused problems. Sole
difference vs the status quo will be that "OS Owned" is also set.

But OTOH, it's digging deeper and deeper into interactions with buggy
boot firmwares. And who knows if not with xHCI firmwares too.

The issue fixed by 555040535119 is comparatively minor, I wonder if it
wouldn't be possible to whitelist those AMD chips which need that?

Regards,
Michal
