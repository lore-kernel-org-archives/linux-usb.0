Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796158494;
	b=V6ERDMaq3pirGvIp5bvuiUs9x8lIfFBX/F9lZln5z8eZW4dVF2UVzGedRUrEJ0BVWbL8
	 5m+2Q1gOGtu764+3DesurIc4H8GTXpCkmNda+M0y6hNJUERfHDALt64t+lQUVCB0L9T+B
	 atIqYU6b9TkpgSPEAt4uD9h5zLgJ+WtFLVFHIgm3h7O+86KTyWVwsZipvAkK6n86oCYCV
	 1a8ifwDeBpTQ1pN0TUplnvHdD+w89tmFMM8v3oKfHs+O0xuc4jWZN/sn34T1ciFmx7Ylc
	 xuS7y7wkO3BukAc0Jeih1UhWjjD7wquf6FIfv6BKfKP1EE+95tEWseQTN8zBC+fE7dQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796158494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xvTFzykb0w9oS0ccQVzhkGXYFDQVKfqlDpDAqiTweLo=;
	b=UhCK3sCHJMYiv2G5w8R+b/h0TZuRHfSxS+lHuL/hzyQl83u7W2MpzpcUTxLqJvH1KMpd
	 Zc4okU4xgJvKxei1OQ9IJIufJ5SiCGqT5gkRTfGf4DrxJE+HKwv5v2tLR7j3v+GOT1US0
	 Hq64EJf/ZlRT63qtoMezrczwx+zjYkBsTIoZn26T64NZ2mleEPpNQw2PA2C57QfxevAgc
	 Vy5xB4/sIyhhZp0WikDQP1asyxpZ8XFGE+3ybVNdfEPBEa6HT+Wg8ry0Zxq9C+p0ohoff
	 32KlBBtV1XuKOkGUs0oZdL6m9aM8CpETCpIzU6VDWGi/tr8BrACyC1ZK71tyRM1zsPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=trailofbits.com;
	spf=pass smtp.mailfrom=trailofbits.com;
	dkim=pass header.d=trailofbits.com header.i=@trailofbits.com header.a=rsa-sha256 header.s=google header.b=GpckA+wS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F196606A31A
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 20:54:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F196606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=trailofbits.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=trailofbits.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=trailofbits.com header.i=@trailofbits.com header.a=rsa-sha256 header.s=google header.b=GpckA+wS
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so129096045e9.0
        for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 12:54:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796158492; cv=none;
        d=google.com; s=arc-20260327;
        b=ezYJSOKFmNs3gQNz93uUSv0SDyO5BKrvXQFn2hY59p//776yrqY468IA8Yg0Y58UXq
         eOtffq/iuLBYm4n6tJkVEk6tWYVTSOUo2baUEF8POaSzZIFaghmrA0HGmtH2rwkruxAH
         4149zyPK0AbvEs3/mqFdf0yn1UI+1EKxOFd5ArkPGVqhD/v8++81oje/orafCfxUWzxp
         CoqTIFlVmdngE8U7eyATHjVfKtl0i2ONJXIeSLmQu65BHn9DefpC+UgqZLuOqmnWs64A
         cprcqe0xrO/nzhfDjzuisMiyV/1dOzQ2kn3m6Mc/VZcXDc62+jSNdA3MUCP9WrbM3uYv
         77Zg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xvTFzykb0w9oS0ccQVzhkGXYFDQVKfqlDpDAqiTweLo=;
        fh=xrpCjpm65XkjGpheuyIwiN5jQLaHN9M9ApkeVm7tbyw=;
        b=rxtPryfbAgg7D8Fr9Rkx8FS+RxmBk3X5Hl9ewFzmHx0H0lw6kPsbgQOFNYeJsf181G
         RuFWjQBp8xJWvfnh99O56h8fWxTb4WCIVP3JldwoZ350amvkScZpgBGHi26Ii/uSkSFZ
         AeZOShXL2Jzo+gQPS7kO2M2awXCsBNDkOEFXZJkp9/S+cjpxgeEuD6vc/p/4tFUCeuCA
         HhdDXs6bcSEa0SnFR764HRSpZvakVEkY9Lv1pzGOOTKC66QWxL9AUsB2LvXSHqxwxmXV
         oUU6xU/syJAwF3cDzit7J1cmXIX/k59OOgE0+YVXKARHb0EBf14U6LcLSxq2SEB6xhzb
         zExQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=trailofbits.com; s=google; t=1796158492; x=1796763292; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xvTFzykb0w9oS0ccQVzhkGXYFDQVKfqlDpDAqiTweLo=;
        b=GpckA+wSNhGpBwLqhN/fVFVZzwRxY1YLT+GzG8S8MqK/lWJoImWFKpttfdAISh57g9
         BAA06yqEMvq5H8PjhUw8DbIbyNVbgmrbsGgUV+Ja+vd89BiTGYFnv2Qd4Lelz6H+wjYl
         Qxc6l9FDmVQTUDqmTTNKhQCP7uCtoUh00n6EIpJEtilYs26nKsx25iHacrzaGT1OSG4z
         NLlJw2pJ2zaVOcx+3QuLZago1/Oy0XWnlaLbh78UstQoW+0MqkAmqqL3Gbe6lAvKjKNM
         ozGYk/xJogB+nYSsy24aT3DLA5t/4GXl0sUhNeEKx9I7DnX8S5vACmHpkwHbFEjwoYnE
         6Mcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796158492; x=1796763292;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xvTFzykb0w9oS0ccQVzhkGXYFDQVKfqlDpDAqiTweLo=;
        b=AZIeWAOw0HYR0V1dZeHailzlUStsX4XgIHnf9Ecqh9qowW3YCuENQNjZfhOII+Nfyd
         HLWw+XJkh2dGg74hb8fVEkrcXjzAMpQPVCKX4vVCDzmtilOyCDSS5M+gcyaeOlc+5LRM
         TOEM1WZqy+e7BojdP95BmHPUlwpARAppgodZFPHZSPCkH3YgvEoQA2aKoF0AoiCe9tK0
         B1wfLOtxPnuuUC3RfALWfydlNXSRZXJHHA0R2jDSM0zukm0QN99KuCsUB+sYPqyn0XhS
         UnUn5sbE5xf0l2JA8PyUyVfuBvAwW/qQ24gyhAmTR9FyNcM3ekjdTkDXUYcTytTXL20c
         uzBA==
X-Forwarded-Encrypted: i=1; AL+hErGf1RyIt2uFgbQn09iC3COkQQzgdLxnURUCaUk8I05812MR+PTBNsXM9gv3iixelDFjKENxKngTCZc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+T5y6LQxVGXnmONWD8ZewlJchO3baQhhUANCYfe4w9AYzrX+KW
	GfBJz0plaHciz5CCMbgUHJDmZzIIv1QZSyhF6BaY7ZaVPGTnYqQ1XE+q17/AQBCC4dk+7Ivpe79
	+agtbGxlRoBV9A0eziCUX4eY3ojdIh++VFV/RPF0098Zb3KMFFG7r3Sc=
X-Gm-Gg: AZFdTZeVdukHBa/jH522vEK93jbgfTXssmhXjnQON5z0odzjjQJOeLT8XnunSqvD8qf
	ELFzTPXU4LBUMTStGDll1kzLWIVOtOHzb6tJWWJOAgTt3i888ac/l7lfn29N5jTCOzZPJpTDVQh
	EjAkW+/777+kbKdCea6XjVaBlTHus/IkrHEVscjQFdkmN3S6TCAPZUOSHSSX7kq7ow6MeaA5AHQ
	bCRai2LHHqcifq5dnjBDvsM7W46cc88fwCwr7s34W3l+FR81MOVrSlZxwf4ewpGBzzI0NFftuxe
	kIo0TKrVV0l9qIckZw7pCvVgmhBdbKRxKLpY4TvtAEgg/rxcdEVBcJ/sfKxkSbLbDFYQ4peessI
	DCkH4DALRVK3PYZgyiu7Mp6/mev87lk6LaPR2peZELp0CDCSjImljVxV1ouUfdwFMmzfbbvA0Kq
	eDR0fsmM1r0wJAzFu6QRdC4Yztbw==
X-Received: by 2002:a05:600c:37c6:b0:4bb:7033:c938 with SMTP id
 5b1f17b1804b1-4bb888147b7mr768643495e9.14.1796158492190; Tue, 01 Dec 2026
 12:54:52 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201202438.32470.9674.04-xhci-sg-length-patch@trailofbits.com>
 <c6093548-fa5e-4869-8847-68f00eae4607@rowland.harvard.edu>
In-Reply-To: <c6093548-fa5e-4869-8847-68f00eae4607@rowland.harvard.edu>
From: Artem Dinaburg <artem@trailofbits.com>
Date: Tue, 1 Dec 2026 15:54:14 -0500
X-Gm-Features: Aa3M54pU8ho0n1JcJyxwpTVnPb0pZxK1hB36zhlO2SPp_S1bSlAyvcKCDHg9mYo
Message-ID: <CAP3zxaBwizYujUrijKYc4juwrFQ4aYkjLDsq5JxVk2Z+85qA8A@mail.gmail.com>
Subject: Re: [PATCH] usb: xhci: reject bulk transfers beyond mapped scatterlists
To: Alan Stern <stern@rowland.harvard.edu>
Cc: mathias.nyman@intel.com, gregkh@linuxfoundation.org, 
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Alan,

Thanks for the quick review!

You're right, usb_submit_urb() is a better place for this check, and
it covers every HCD instead of just xHCI. I'll prepare and test a v2
patch that moves the check there.

Thanks,
Artem Dinaburg

On Tue, Dec 1, 2026 at 3:43=E2=80=AFPM Alan Stern <stern@rowland.harvard.ed=
u> wrote:
>
> On Tue, Dec 01, 2026 at 03:24:40PM -0500, Artem Dinaburg wrote:
> > A bulk or interrupt URB can request more bytes than its mapped
> > scatterlist covers. count_sg_trbs_needed() counts only the mapped
> > entries, but xhci_queue_bulk_tx() queues TRBs until the requested lengt=
h
> > is reached. After the final entry it continues from the last DMA addres=
s
> > and length, so the controller transfers data outside the mapping.
> >
> > A USB device can cause this mismatch.
> >
> > Reject the mismatch in the existing counting pass, before
> > prepare_transfer() changes the ring. This also rejects an SG URB with n=
o
> > mapped entries.
>
> Why are you trying to fix this by modifying the xhci-hcd driver?  In
> theory the same thing could happen to any HCD.
>
> This possible error should be handled in the USB core, in
> usb_submit_urb().  That routine already has a section specifically for
> checking transfers that use scatter-gather; it's the perfect place to
> add your check.
>
> Alan Stern
