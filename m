Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803058;
	b=VYkh6Xe9kV+crJQISBrCIVtCfsWQ2A+izZ8QGw/wR0xyzYNPvTo+BwizmbhWCJpvEORZ
	 IxITu6p1ruAfjcxu1i9B/YFIoR2WOSZYpox952Wq9QTSL/XoUxGk/X5DITVVv31r/cDyF
	 +r0j7Z1/FHN9Tvr99eMlxilv5VqjMP5wItuJM/XKAI6uLZ9CFUyaVcYZltpuiqjQ+IPrh
	 2YBLUeS1VSHgK+QfPvVz4qL55wTCEloPWnh/+knO5nB4Hf/CyW8hE0xIJ4FI3YEhuUWVO
	 rozEXI0P2TQiHiZ5dTChNBRtDVh7H2H5ySjvmTbptX6A+T8yRpOKY0pv/pmljqBs+UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:X-MS-Exchange-MessageSentRepresentingType:
	 Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-Exchange-Organization-SCL:
	 X-MS-TNEF-Correlator:X-MS-Exchange-Organization-RecordReviewCfmType:
	 msip_labels:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=3Sg1qNO0id/qt0CUbSwY5tb93FeH7lWSS0fq3iz50Aw=;
	b=y+FjDxxqpJ1WeZvjoDd8IfdcTlmSNM7DJCGu67JGQu8nuvEaxeirD/1q0WvfcqXILy4t
	 lh/FkH7vAh8oxUNKQTJXr9jR8qIgWRYnExIzaHS9KC0GLj+gZYv62NeVeGn/+K9p4izwn
	 tgS/vLJ7iGMIFH2ZvE2jMyjOuplVXMjs10rKOYbNxMdBa9+ACv9i5mkWEL48QXw/cRqpu
	 nEy92l/1R2fGZ5UQ8EriQO0hYtETwX6GqkEMQrW+Jue2FCZe5Sdt/juo6CGW4HelbmBE4
	 Q0gkJ5VN2XsWrDGvKOS+LxQDKXK9GUoT+2wnyC4o8xkWjseY4xd5mwkNpUdSgzJpwaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KRJ6we1D;
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6327606A686
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 07:57:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6327606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KRJ6we1D
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b315dd057bso2323577b3.1
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 23:57:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796803057; x=1797407857; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:msip_labels
         :content-language:accept-language:in-reply-to:references:message-id
         :date:thread-index:thread-topic:subject:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3Sg1qNO0id/qt0CUbSwY5tb93FeH7lWSS0fq3iz50Aw=;
        b=KRJ6we1DE4RgdN8FinCRT3pYVdZbfvagZ14Vhhtx/xgGkgj82imiZFPILiAwfyRwEY
         enbIQC508SpDC4oScZpXy+oPo/HoekLAlPevqFV21pHi6Uxl9rKDT00okufanCo52g+B
         kaRj+oCS5yYuVfCzy63r3iGaBCjGOZ3ovoN3GAlGioieE4/j1xKHbrH7eSanXNOAdDF3
         /Mbb794klp75SLM1natIQga536uIhGG8I4qRwoeEO6aE/Cohn/nnZcneHOFhqbhrSWkQ
         c+I5j/aPau6jAJCH5SiyMIh3v7m37UC6xS1TBtkIm3jShj3BouJAVpIggguBd96DFss0
         2Unw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803057; x=1797407857;
        h=mime-version:content-transfer-encoding:content-type:msip_labels
         :content-language:accept-language:in-reply-to:references:message-id
         :date:thread-index:thread-topic:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3Sg1qNO0id/qt0CUbSwY5tb93FeH7lWSS0fq3iz50Aw=;
        b=Qr7FRR/8sqYsCdvol8G1lIFdERrgtIWQGT6yIkPFr11abnqRpORkXasDtevKGo3eTp
         QVdt6HnSsOkX3Va7c1ofqdI5td6vQT8Bo65Ucp16yUCYT36wX2YUWkWuy2C7T17jJMek
         oo1uvypTGKKw7lUMNDBK6VISiydSrZ3Ah50Wes/YRT9ZnRw1u3YoeseUObjjpvQXVSgA
         Sc0PX5oSMpv4HRz/MZOb4hoHoeiT763HvtQfKeE27KuAxqgjBqTFCEdR7KIDENtzFGsH
         IuTFktUNMcZsCPx/+TEcTmznO3+I+H4p5vv3dwZhA2W3SvhFFsVr2e7C4O7SuPqBbI6B
         PhLg==
X-Gm-Message-State: APuU4Z/AeEsBYssBzbKQHSwtg2tEiKgOEkmQqa/Lqvrq9do1crffUtRK
	NHybL55U5Azr4VoT8CU2ieRlxBYXR86iHePzO7Z1M0vYxltyJk6IKVa2udme7w==
X-Gm-Gg: AZFdTZcaBxEW9Cp/twdAKgW6r2BSBy97xm9wXjsSLS19aFF1yqPDSbOo0YF4IFFFfDs
	kn52q2Nw7rsmzGZ4XJJgrsJDI8uXuqjoTAfetxef2etWLZ/laS7cG7jF5f5Xrb5cpHPAmPLpOxK
	QTnQ3gty698VlG61YCAlsPgh26hGoekbDRmltiizOweWW2laiKL0I5yOaIV0GzBROfI5P3mPbmB
	Fwn+pC3c/IPJnt+4XRfwuVTweoyq3ODxqrbItKRB9DtydureOcBuxVa9DCJayAqWIDKP1sXitfk
	9wtJlTgsTt4dmTCfQPp49EjtywCdLpTkZHRjJBpj91RYbcs4LQydOIZgzb62iyOEHUoKOR/r1Xl
	5uzyMlhCiCNL6qXqEv9HOu3UiRQx20xixLe0PPDSJ74551P1gmBAaoMOZ0n9BLEUnNmwWGXGEJS
	MlqjA8Ml0aESRmv0PI3zEXSyoGQFJpf56gk5+koP+aTaIzPPciYfYT6RTs+ZXazptGkJCUwLH3O
	9PLWee4hz0xTb/XyjiBD+Ehmjx/PDSnTXqWuP9oStw+dygu55pa9m2ogxqX+mbuOSVPOt6Y87zl
	LA5f5rzdMT+jwbHGdE6tOUQwttCp7gXOTuktd71bwKiR6/gjk0brCs2Ynkd05lmB8dpZOyZ3R3l
	5QeqfPAX+D8Ocp5Ezd1z6o84=
X-Received: by 2002:a05:690c:85:b0:8b5:ce8a:286b with SMTP id 00721157ae682-8b735a4620fmr9866167b3.11.1796803056684;
        Tue, 08 Dec 2026 23:57:36 -0800 (PST)
Received: from SE5P216MB3426.KORP216.PROD.OUTLOOK.COM ([2603:1046:101:402::5])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7364ea303sm6922517b3.4.2026.12.08.23.57.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:57:36 -0800 (PST)
From: Stephen Eta Zhou <stephen.eta.zhou@gmail.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>, Thinh Nguyen
	<Thinh.Nguyen@synopsys.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Re: [PATCH] usb: dwc3: gadget: Propagate start errors in soft connect
Thread-Topic: [PATCH] usb: dwc3: gadget: Propagate start errors in soft
 connect
Thread-Index: ATQ5ZS1jf8s11KNe384z1pvuGoTc5TU1b29p0PLvZo0=
X-MS-Exchange-MessageSentRepresentingType: 1
Date: Wed, 9 Dec 2026 07:57:31 +0000
Message-ID:
	<SE5P216MB3426C9CD3D296DF8440E016AA8552@SE5P216MB3426.KORP216.PROD.OUTLOOK.COM>
References: <20261209-codex-dwc3-soft-connect-v1-1-c939058c4294@gmail.com>
 <sashiko-outbox-258285@kernel.org>
In-Reply-To: <sashiko-outbox-258285@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-Exchange-Organization-SCL: -1
X-MS-TNEF-Correlator:
X-MS-Exchange-Organization-RecordReviewCfmType: 0
msip_labels:
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi,

I've made a few changes.
Please take a look at this patch: [PATCH] usb: dwc3: gadget: Check for EP0 =
enable failures

Thanks,
stephen

________________________________________
From: sashiko-bot@kernel.org <sashiko-bot@kernel.org>
Sent: Wednesday, December 9, 2026 3:43 PM
To: Stephen Eta Zhou
Cc: linux-usb@vger.kernel.org
Subject: Re: [PATCH] usb: dwc3: gadget: Propagate start errors in soft conn=
ect

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: dwc3: missing Fixes trailer for unchecked
  __dwc3_gadget_start()
--

commit 2d26538d8ff5260e9e6dfe50e049e37c550cb0ff
Author: Stephen Eta Zhou <stephen.eta.zhou@gmail.com>

> usb: dwc3: gadget: Propagate start errors in soft connect
>
> Occasionally, EP0 initialization may fail, but the subsequent process doe=
s
> not check whether the EP0 OUT and EP0 IN endpoints are actually enabled i=
n
> the DALEPENA register.  As a result, the DWC3 controller may still enter
> the running state even though EP0 is not properly enabled, preventing the
> host from completing USB enumeration.  In some cases, retrying the soft
> connect can successfully initialize the endpoints.
>
> This change adds an error check to abort the process and return the error
> to the upper layer if EP0 initialization fails, allowing the upper layer
> to take further recovery measures.
>
> Signed-off-by: Stephen Eta Zhou <stephen.eta.zhou@gmail.com>

[Severity: Low]
This fixes the unchecked __dwc3_gadget_start() call introduced in the pullu=
p
path and later moved into dwc3_gadget_soft_connect().  Should this include:

  Fixes: a1383b3537a7 ("usb: dwc3: gadget: Restart DWC3 gadget when enablin=
g pullup")

--
Sashiko AI review =B7 https://sashiko.dev/#/patchset/20261209-codex-dwc3-so=
ft-connect-v1-1-c939058c4294@gmail.com?part=3D1
