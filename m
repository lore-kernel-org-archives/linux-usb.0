Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796170618;
	b=YeGssx4Eepi8q5IkXgf3DVq1zADDkBb+u65GP79QM7DXdsJ79943GHgsw+upW1C8yRC8
	 NoHYzeHGfm5dXeu+biXkdkOG7kN4SosYWbZfpz0DaQIkLFS5jPMxFtLEEKcZ5GhkqmIKD
	 gjxTaUi8+NKn4r5Lr75nGQ8ISK5Ehw0gE0Mu8fG2bvT2iJ1n61+r+b1feZ+4WxsuJfw/u
	 j4rZONHkfANLUUMlQOsc3jj1vekutYB+ru3EWfQD4xr5PQXORcGvLszH8lLdLcTH1NMbd
	 jGl9up5HMHq0iccCWcAoygsNE3363lb9xkNP2ZIcrg0fh8XfI7UZwmi9Z2ho3g6AlFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6byqvagRBmUQ54FvSJdHnr5eCN5h9TawSe7g131DaHQ=;
	b=YJ93pp9aF0BgPv1nKSuBmH7AL2v8q0rZBmfzf9mHXR84Yw+KJBH9T0lVVDJ8lxwJP4L0
	 PIrDyt/Oja0LTAjtQKNTQsZZ3gsohuR6ny5mpdbX7NvC3pJfnUDqAsE02iAUoEC6SebaP
	 vqdLRHtZ4uHRWe2UphZM4dPQUPdstWDyQWWJ/jjksw/bUvCo19tJriYXgyUjtr/OlXXcf
	 Xfzk4OTPXkz3X9W3jIbUrw5Gs/rojf+QNqKUrkyO91M//eqkLUBmHnpos7yWHdjnJVllO
	 VhYs5E0+2Deap2KkfkZtpjixS1XBxlYos3YUW1jYMDv/JsHvOuu4vcBnF96Z2OI6k8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EP99qlV6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2E2B606A322
	for <linux-usb@vger.kernel.org>; Wed,  2 Dec 2026 00:16:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2E2B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EP99qlV6
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b487f44ee0so5782722a91.0
        for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 16:16:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796170617; cv=none;
        d=google.com; s=arc-20260327;
        b=nCfxw4Hl9T5Ui9E1YAIm/IRu1txC86R6fheXtUX8iyMW6tT+YkR/D2tZBbc5GtZKZx
         YGNUE6nD5zMwCcIvI8fEvQEL4xyKtcO0YXWmdDMwG/bw31q7ZrsHj1Kf9QJGzYsCwujM
         ub5AltS0a7nwgS9VESAmzu75VrbjwvHnXUzBdq9U4clcFs6C4oumizYSALiGxkpMP48C
         J3PlESMofpyERjQ7KLKluQE3Q1RDoGhe+bn3jBsMzrlPgT1OblnW/gYGpil9lMyZAisc
         XigSKdq0RV5GSLbHPFkBuSFqqpbH0s38VJhKQh38dvmKjLSJ3x7hQbTvw0lsGOIuRz5Q
         cNLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6byqvagRBmUQ54FvSJdHnr5eCN5h9TawSe7g131DaHQ=;
        fh=IiBm+GnyaxYwgRdS9HcYrG1nMgSLgd2+uSRmLCvsGqU=;
        b=kinCHqVALwTeVR3mctGGaQgnrjavtlkadxYtMA5tL/IL4zYd2izvhIrZMofnuzIg/0
         8ZI1jlGk059T/Brc3EOBkLnrJQO6gWqDyyNUiTThAyF7VWmsnQ+UnX9J2QM1MDOEqvlI
         BnmPycuEW7LWtGu9OSluSWGzJoOVofndwpN/4UVg46vvhZTl5fx3dCaIE6To6dU6rDbK
         dkeB0Ido6UP4DLBph34Vp3sRPvpaiCQXoMn29YXb8GS4/ZWxbqFxQvxzsp6juq2UdU6t
         txekC1v5jUKkQ8xpl2N1Dk4LFiIW0Z+Micce+16RHDVAKSq+Grfl0Q3uNX620O+OTDJ4
         76Mw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796170617; x=1796775417; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6byqvagRBmUQ54FvSJdHnr5eCN5h9TawSe7g131DaHQ=;
        b=EP99qlV6GbHKqGAZx2W1F/7ttpJj25xz971Xgrmq4sDILV4u9YMSuCBA71wcUZektK
         EFS1sRxtoLCs+touWoLjkgpfTvQYcGxteR2HFWwvj2UItrWXAgp+wxUVADF1BqcMJLbh
         l+mgk7glXXWy33+NjUGuOGbpEnFa/nRzepSw4Ou+5E+0uBFY1jZckvwwoemzTd43GQDr
         cxrx7QIkCpyQShfdrG5Aff9W5CJVuMJvRF8zm5UBgB7D71d9SMyBNzVwiYkE2GF0dcE4
         h0lS/vpcm82mvK1zTPdWkIQLHTDWlb77d/t5GELLNFAcXPoyzKWco2M6xEWPdw7Phnfd
         IzJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170617; x=1796775417;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6byqvagRBmUQ54FvSJdHnr5eCN5h9TawSe7g131DaHQ=;
        b=nN0KcxLsPkndemO0t9YIrh9dpUt68wfGVtgQ2dAfqF+To8wZXmt30tEt+9QApvUg7k
         GpJYiVfADnWd6d/1Yidjyfm+OMMiFyiBBLsJDiYUNYT6DKC2+Njflxcd2Fryw1I+5m9p
         Gj/AlFr5Z71tberX3a0cLY+ovsKQ/gdbf4R9veWw/szT6n/hqi909aIiygDmkf1jIeqw
         Bv2+/3myW93zmHdBn2rxRR6yWQ6aLu197eHVtzkQFUQjHAB6pCcplrY1fcOq75IzWNTf
         Q9JpdlFI/amP64PeKBKCIqzQzBvGX/YaIUmXTRxgdQgWl5h0VFDVU7dY8pt/hztpk1KC
         RidA==
X-Forwarded-Encrypted: i=1; AL+hErGHv5tPIXsZQjDAGbNktGWHtTFViG9HwPVqZM7TVLJjkbaXIUIwrB6+RenMBHtgPhFJ+5y0WIFn/VM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/F79O9G+oQJWdXAIGV3RoiaEcEMAXMjYcna5lxrxsaXv86dff1
	51e/kyfIsZ90tQxpHJWBZFMZ3WYMd/i0w/tqGFFz3x6j4/n99V5/0fxhi9gPcATjyKynPhrVTJx
	d49bWILTFQqY5YvyVYmUaDey37oCcFBQ=
X-Gm-Gg: AZFdTZeV3ms18PbUF95WJFbMbVHm2eH1n99dDmj+WZ1opOchsil8ePvwlHsYskzQOf2
	R2U6RpKDcjtJp2sKRWg0N/WYtzVqDmqpFIXmM9WMoRRcBltwSzaoBcad6ggOhjXT+3yNbrW7J1R
	Qc9iA4b6HPxGu+v0Icq+n6f2uiOUb0/9D/3GF6Y7aRraOLPeHaWBq5r7TzZNRmt1xusEFjSvibY
	nxCyczpaftdEEqe+JvrFSpOsiXP01Eg0omky8S9+ckKwum+XNxC8j/KPCc5uWpgpExgTD7KOtYj
	8FUZaHgeWG7fecoBAYcJ9qzlItP8BtUccLrap4CyMjGIQjDvGdh9cvEE9IgCJAVAb8LYgP1/nhY
	8NpwhPSntxyYAl8TxgQ+ljUSBL84b5cxYt10M8quVs1cEyteHMkIfIhDwnJMw68qFJ1ii+zM=
X-Received: by 2002:a17:90b:248e:b0:3b5:29e:11a8 with SMTP id
 98e67ed59e1d1-3b5029e13e8mr17569984a91.8.1796170616620; Tue, 01 Dec 2026
 16:16:56 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179614798712.33165.6390246372882963885@gmail.com> <20261201225012.35ce8d72.michal.pecio@gmail.com>
In-Reply-To: <20261201225012.35ce8d72.michal.pecio@gmail.com>
From: Munique Feitoza <muniquefeitoz4@gmail.com>
Date: Tue, 1 Dec 2026 21:16:45 -0300
X-Gm-Features: Aa3M54rFzJsGlqjmFJ-2268pktHfXBR9tA0hEOSyUt2o1CfS6VjQvyCvnabyKzk
Message-ID: <CANA1Db=rrXS3gK0c9MnBFbJvDmYU1aEXV6HQ80+N852DjJh2Gw@mail.gmail.com>
Subject: Re: [PATCH] xhci: pci: Reset AMD 500-series (0x43ec) xHCI controller
 on resume
To: Michal Pecio <michal.pecio@gmail.com>
Cc: Mathias Nyman <mathias.nyman@intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Michal,

I tested commit 555040535119 ("usb: pci-quirks: always assert xHCI OS
ownership")
cherry-picked onto v7.4-rc1 on this AMD A520 system (0000:02:00.0, 1022:43e=
c).

After an s2idle suspend/resume cycle (rtcwake -m freeze -s 5), the controll=
er
resumed cleanly with no "xHC error in resume, USBSTS 0x411, Reinit" error.

So commit 555040535119 already resolves the root cause on 1022:43ec as well=
.
Please drop this patch. Thank you for pointing me to it!

Best regards,
Munique

On Tue, Dec 1, 2026 at 6:50=E2=80=AFPM Michal Pecio <michal.pecio@gmail.com=
> wrote:
>
> On Tue, 01 Dec 2026 14:59:47 -0300, Munique Feitoza wrote:
> > On an AMD A520 chipset USB 3.1 xHCI controller (1022:43ec, subsystem
> > 1b21:1142), resuming from s2idle fails Controller Restore State (CMD_CR=
S)
> > with USBSTS 0x411 (STS_SRE | STS_HALT), forcing a controller
> > reinitialization:
> >
> >   xhci_hcd 0000:02:00.0: xHC error in resume, USBSTS 0x411, Reinit
> >
> > Add XHCI_RESET_ON_RESUME for PCI_DEVICE_ID_AMD_500_SERIES_XHCI (0x43ec)
> > so xhci_resume() performs a clean host controller reset directly instea=
d
> > of failing CMD_CRS first.
>
> That makes little difference besides reducing log noise.
>
> Can we know that no such chip is able to resume properly and this
> change won't break systems which work?
>
> Please check if commit 555040535119 (in mainline since v7.4-rc4)
> solves this - it has fixed similar issues on other AMD chipsets.
>
> Regards,
> Michal
