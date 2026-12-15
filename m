Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797345060;
	b=dX4pJxTmKm8Qax4TMTmJdx2ZDXz2QV/p7mS/PuYqWQU+Pa/Wm9ROohaqDn82rlHudu74
	 t0l3ol3aYnukuknNLHtmucjnkvEPh7RjxyIWtb48IE373A6YcZklBsgDrPvZWHCPeapGY
	 1dO2zDds/fhiXSua5GBZtdREkOakZ9Dv/ejTek6pgzHQoB+qX0wKd1/5d2l2+RdtoU72S
	 bhUNBJiXa0EbYqDjVkWeRDM+QcbGox3NT+EQrj9rvG1QbAaV1AuDzMjrkZ04lrVG4IEeC
	 W/nkJaoQ3awj3g1v6GwFB7OIWoTvXl9P28lJzrA9gSuwBnlnbA9v92dhCq5kITXqYSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=ysIryp+uLrmpOK3QiyL8pmwMxKUW8VZIXmZSLKIjciI=;
	b=NwHSULXHzgHg5Uybrtqtufon7ZVAwTQi5AptAGYUltS2ATsnFRo0Tr37NiZMPJ2GQF07
	 FIdV1mkI7p+owImf6qLoMvLJ7qyLJ3Xn6ZKuhojhfxdlswNRrv1WY4l7uP9ABKWLMdibf
	 H4rbwQd05tSx+JUVjb/DpsyX51ZLhBlKleJ5E3sFD5wZKBpJ3j8ZhTQz8Xfx/E+2h2kY/
	 eTBbKlGijPOAPM8gAIGF5lLF17PSBq2hUZi7bQ/It8lJqk/9m2dPSTDA7S6lbDnxgMoSI
	 5n1d8JvoSCCi6mWYbEmVy4rKaYTCYHhoS+TPIvHG8mJvcRPzZi4Flt35cjAyogeDyOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q9rPJsWw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D770606A321
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 14:30:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D770606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q9rPJsWw
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67db0791748so882231d50.1
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 06:30:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797345059; cv=none;
        d=google.com; s=arc-20260327;
        b=jGADFiBcOFPEyCf/yISBQ0fLO4Qn+CU/BCnF5lPKnwkwfzHOzgHkpeDlZJZEZ6D0FS
         X4Bee59ugJdAGKFEcgdH3mdLYp5HB6kPS3Cka6tCTVpN7dGfaMecJNrJGnmNhDM72bti
         hjbzE48Y0gCTaEJXgKW4kCNYeAsjE9RgcQJyfUMyiO5oFNxxMSeI8fUVaQwBNZDqv5tm
         Qj2n1eyUdcv3isFRhcKsHiu6olgEHfREBrp/F7+0BstRZfMIx10TUE2sqNV3mt1Ur5mK
         yJlOIVh7lxoQQKkN1FY+KdoH7PSbvB2YzhAzPhjx4khzpg8N30/pq8igPmNMz2JtYlMv
         SQkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ysIryp+uLrmpOK3QiyL8pmwMxKUW8VZIXmZSLKIjciI=;
        fh=Ly3aJG2LNnBX2DZ3HKkzH3naRE9hlWkB0INiQusanZ8=;
        b=nziz0XrDXBEEABGl57ChftWJgwzyheVZJpcjsv/YIwmR+w/w+49cQ662EUKTwGYvmG
         FAGOS5Ug9DmLczT2tDtOgA4Bk+FyO2qEmp2S8Rn2CwhQ4NEFZ3a7epstgc99pBBFuqSH
         mKswiBpE+w+eUlnKT9QDRT7qKKhUSbdzZmygk5pYrAVFnvv6hxAMXF9F7+txkNk6PyCb
         lPVkqq/pbWXhq1ZOTTz12bzJqpxEBOLETQ6fmabOP7ESm8LL/0z9dNpCngGCH+NoHH/i
         7V2F+cR0At5Vu8DbllJhq4U4uuMMB0PiqXx43T/M1/bw8+MiJXOpCophsc6DatkMXluN
         hSsg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797345059; x=1797949859; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ysIryp+uLrmpOK3QiyL8pmwMxKUW8VZIXmZSLKIjciI=;
        b=Q9rPJsWwGVTXkbWMR5KB0VlTJ6spJmCbn8LxH5Ps3zN5lieMupbyc1sxoqIrn/1Z3f
         Zm5V61/If+jmCNdtrCL0YClKGZE1fT9o7Ez651YuzNC1+4MbqSwTQawOxbMxtv0c25nY
         qA4JCxj3LvqZ+cu8luOcWIutB1dL1Ye3/nCvqV0TrogjwO+1Hd9RYMbIgUxy6Hnp3Ghp
         6fBRS5FHAnREbBnsfigZQxDomRzQJxRyLbE7CL5oSRegVAcrBBv7hut1zi8xUobMAwc3
         dRQoc3NVZGP0oTaAQ2ptA7Gzr9MM1BmsO9AzJrs5d6rsiTzwdv0WNHQpC7l42XUw32Kx
         xZlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345059; x=1797949859;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ysIryp+uLrmpOK3QiyL8pmwMxKUW8VZIXmZSLKIjciI=;
        b=IOjiRQlnIQS+XN7wXR7RqxnbrcK19QKAYKPCW8MwfY45NF+26gEC/00oU175vSH/G1
         a5uGWgkX+Bmxax139HWM8O/9MNJVyDejr7ZxHTeNvjMYSRbHMKdmraUaQe+ipSgjKYoB
         jdyNlaNNOGok9mdXovO5yHqrL1Z5ivyR9eFWHShR0iSYnsmzctDJlqIbsGV6oaSR4Pmx
         ahMxf9jDHtoPsouRSsKslGfgNxavU+VRwYGa/JbVF/Ng4iI+TDRsyG7YdYr0AS80gfpW
         AFJGORf37nUlXD/JHK+C0pqeTnfNfuIBvYtc+XHceThaKqWb3jBMeRQmAbv/y4jiACa0
         Xn+Q==
X-Gm-Message-State: AB4q+uFdlVSsZIZplz67fwfG8SwjZLelcv6idnOr6HvfzwC1SKcw67Zj
	66DER3xhrci7wZ9g0zl/6RgHSGqY18IHc1Ll6fLh2JwYAYfY0w/jlr1YkKaynF6o1mxkWr/LZF4
	yfzQw4cPISTwMEdYtwNoMkNr7iod/YQ==
X-Gm-Gg: AZFdTZebN+vpI07kY95yEEEpwZovRHi+YIFaAS8RHSvx+V8iUoxubb+PwptQA1deFHV
	UK1Ss8djBEFoUG5v0Urn779l5qvJ0FcZ4i8VGtFejsZHWD0iNrVjvxIGJT4/qFwbpmHf7YQsV7y
	WMPmlnESGsgHFdMCaLs1Z7kX8ID5+02U7qFarUzELz4qxcaSiDRB4BNmgs5JLCpRqsY4xU2TcpX
	jiGQ6fZP4fMTmhHTwiP7sTGt175y2xBRyreK/Lhdc/7bjhILOgxTr1hurYSAKmceBWTv/BpEZ2D
	6H9rWj88Rpf0O1JScIzCPHxEzTtCkv/1f3CiXgMNjZsjsXM6wz/J1OgET+mM0kYAnZ67mh4tSVK
	BkDxdcZ9PwnnH3OfM+MOgNTWf6P/hksk37I2NopiugevPWDOZe7bLLRALUPyko5TNe22YgPKGnl
	JIO7OCzCUiur+GkS4urJmTpB4xVKh7R1F6PQ7M
X-Received: by 2002:a05:690e:4785:20b0:67d:a4e2:eccd with SMTP id
 956f58d0204a3-68067e47beemr2716333d50.101.1797345058879; Tue, 15 Dec 2026
 06:30:58 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-musb-sunxi-unbind-v3-0-b3c338e97f5f@gmail.com>
 <20261215-musb-sunxi-unbind-v3-3-b3c338e97f5f@gmail.com> <sashiko-outbox-270115@kernel.org>
In-Reply-To: <sashiko-outbox-270115@kernel.org>
From: Rajan Yadav <rajanyadav0307@gmail.com>
Date: Tue, 15 Dec 2026 08:30:47 -0600
X-Gm-Features: Aa3M54oG5-tmSfxidTGByEXqVc9pGCwc3lMTDoyZZvDykak-vfaG4LRwvYDC8Qk
Message-ID: <CANxy8yRuC+B9ZxQ_H0RQYUGDAsudnEiZRAAtOt3JL0-jYrRs0w@mail.gmail.com>
Subject: Re: [PATCH v3 3/3] usb: musb: sunxi: Unregister the extcon notifier
 in sunxi_musb_exit()
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org, linux-sunxi@lists.linux.dev, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Content-Type: text/plain; charset="UTF-8"

> Can rebinding musb-hdrc leave glue->flags stale and out of sync with
> EXTCON_USB_HOST?

Yes. glue->flags have not been reset on child unbind since the driver
was added (744543c599c4), and a rebind gets no fresh cable state. In
current kernels this cannot be hit, because binding the child again
fails with -EEXIST. Patch 3 makes the rebind work, so it can be hit if
the cable changes while the child is unbound.

This series fixes the crash, the failed rebind and the PHY power count
(patch 2). I would like to keep it small for stable and send the state
sync as a separate patch: clear the per-bind flags in exit() and on the
init error path, and read the host state with extcon_get_state() after
registering the notifier.

Tested on the K5C with v7.4-rc7: child rebind in host mode, OTG with
Gadget Zero, and a test DT that shares PHY 0 with EHCI0/OHCI0. Not
tested: a cable change while the child is unbound (the K5C has no ID
pin), or a real board that shares PHY 0.


Thanks,
Rajan Y.
