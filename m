Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796747265;
	b=vb8/+7mOB3QHv5ec8XPZQUp6e1Nu3CSPsMk8+bhHZTSnNdgJObNjo78reIZOh0/SkYsL
	 zUX7Z4CzE5CCgtJlLIQQjkKWo5pULXjbEfDEEK+yg6j5Rr48ounP66+Ul9MNSG4friv4H
	 COBfmCPUh6I2rMdBWHAg+aX6VzkEXOQg3rTCLJyLa2UOUpdxwj17lqalEVYT+hXDnhmt+
	 XFqL+QbNaa31IFbEcSBmh+5sZDH/G+ge8mmxKzeiEMEW3Z3VDf3nJQ98HSmGE+EhXfwUB
	 OxWGKlwNXLv2W78xHYeVhgS15Yyz9ixatAXBUUH4xw4+q/bisoaHNIOI+Ke6sycD1Ig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=fdQVTzkxdTDh4iGEmTiB0iU7rCQUJgacoW0eJcPGtAA=;
	b=I7dvjx68QThTzDqKg7qmtmhRLcv41eaRFTLiK9wQmNZDHvTzeBN5uwysPc7wtsvEwWpA
	 JpaVh5548JvH2RHWWswqDMaAMwjkeeAUVauR1abzfwK3h5L/O7Ct9d+ZfCeSv3fvd9V8e
	 iPlb1/EkHA24Ya8N7iemom0pr5bUvo2sJvjSqgW3fyonWDpJGYBh2jq7ZJwD/+WoRnUyV
	 6zeD7A3B4KZ19i+tLWq992alx8QmHrnzWnualoYGOfZ+D7BwLh1nSEZOsD9tzg5l99spB
	 FQJ8OIorbOBWmfAo7puGctkHwjLRkqw8foE4yN4oDLnNMBoNLByIuJYbq2fPuc67dEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wn9U9JwV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 857E7606A31D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 16:27:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 857E7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wn9U9JwV
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-55c38cdd5b7so61332531cf.2
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 08:27:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796747264; cv=none;
        d=google.com; s=arc-20260327;
        b=R7ZarS+34umwRQlyBJH9teekET2JLgGTT2Zy7pJH6jyOutN25nIrL09KRDRo2VZ0m+
         MapUqojGiGsJRSjBiqCuCEqKmHM3WUxmxd/8Bgqz98BxcQrGcJErZO53Ve3Wxja+yNle
         +8g/mAiijhus35ZN915cT3ScQoYOZYgZ/yqrpfvfMk7fOBAQSyZyMa4AAeeqEAgGlrdx
         f21x408+Mk/YJKN+iy/26YnbZFC4eh/RI2undWtH6KjXCKanw8Caexe8MqsD9VrsDQRn
         Ks+FqqQP1r9inWkkITiD2+QcKjCD8VB295ZR55cGelY54TuiyVjffrhe3oMcAJMC0Cp8
         vI2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=fdQVTzkxdTDh4iGEmTiB0iU7rCQUJgacoW0eJcPGtAA=;
        fh=giKj3IkXDpfXwRRsVV8dSlFl3Jfbk/e8ZcfdsHhR8C4=;
        b=SiNgDJLMBBclOxjC129q51ga/4Z6yWDxqlL2JSWoZdCi52/NCCFTHtoQF4ma/Ov+AB
         8OqVS88jFp6DCauDoJajoOQtGvUD8cVHe/hz9Ysh0o3qCJoW7l7sIomcsQ1y1tP3p7GJ
         l8ZhixNoOzSwyIqcbgr7nGyJ3QkF20rK6aN+ETsjtBhsgrDr2J5r9WomQu2Gh/IqmkP/
         jmtdMm2DUWpk3QBcutsIUkHrHhOYvP8talh3RETVdz21PkqcuMjOPnwD3bU4/E6rFVfJ
         appfMNX8P5+G4ci9+7vrbQJl878sabToNGtOqV4w0Qr4JWYcJPOXWj0VBl65fpa0xJWQ
         2BYA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796747264; x=1797352064; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fdQVTzkxdTDh4iGEmTiB0iU7rCQUJgacoW0eJcPGtAA=;
        b=wn9U9JwVUILNgdzFU2DT9cZemIGcNdyybuFc6d5/D+7d3byCXpdf8Gc3Cadkrh/a6U
         JbSsK2QUDbpgumoYuxc7SKod9R4gAQY7e8xXY9D/Qs+dVO/tSWTNMgSeFJaF0sl8p2rD
         BJmutitbcZqdIXdBcUWmPdbuLfMBTYUfHqaz727/hPZ1ltiFdqk4FkUIagsrtmr3g2EW
         WkqqTsBhyetWvu79p83rEuay5GD4vYE8aVzNBWaOFGjKQe7aLdPqOkmUZs0FyCqpqh1d
         02fipXVX44mncajq1lIBpWHZEWplelfg5+g+sBNP6eO9gVbxOO1xydF8tqD3Y2U8Ytgh
         bVSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747264; x=1797352064;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fdQVTzkxdTDh4iGEmTiB0iU7rCQUJgacoW0eJcPGtAA=;
        b=KUo6uuzBW+9mn992s1VMa02Rw9pbGsuat5bfnYpbXoDDHILP7tbwGzYWEP0aUZZQ3z
         cUn0k4w8SaHu42guOqdXKcC61StbP19yDqTGOn5rEO1JA0wm6x42Jvr+S8EHjMDHrve/
         1bYosldN54Ns4vM22F7YSyTCeRrl91hqkJ1ZQtMBS9150MPiogjwMt3K2k6BpUcPM+kR
         5epozZIGuxBd/Snecbb0W9knuU5/0qpDR38aB+c8eZuMA+YZOlKsMo0AlTRmytp2tZJ9
         BtT+tsNjqfOHwV8MuKMH1VPLxNAhppx95gMyBHu7t/Lp5WknOlBwrcgUWvDghmMMMvQs
         xW/g==
X-Forwarded-Encrypted: i=1; AL+hErFY01vKmJZn7MXvr44TalJTRAPc9W3g38LklT6HBNhsw00aLVaQF4YLIaEQRtgYTas0gEagp8GzKh4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8J1s+iSDYiJ75SN8F8U7E6jnKsUwo+T1sAuXTpMgEjg40ZWDLg
	tt39n/aahyJ15jrhrrFXGEk8QKiesF7rFengBzV//lLEVHj1pszFQSzNfhU/diUEO2Yj3a9VFAa
	KOW8SINSxBMuqnHuf6Woetzbyce+XS4U=
X-Gm-Gg: AZFdTZdILG5bCp+aPnKegxndd/qxJQ5aCM0vFzyqqGrllSv6/kNFIG07Q/fjg1hnDW5
	W+jWJnPHefT4WqVWtsTFTUZ7ZsvYa99/s7td6L5BjVL+G9Rm4R2VuHVJ9KmPoSQCEWrIUITNCSB
	m9fgqSKbNSC4JUQso0wY2iwTDM9rj2HpRONl0OLITg1/f1NbfAY5F/GmR2VjWn4cRlQd0ZdqwO6
	6r+87WcJ3DVEm7SFy5Eg3bE6Sb35w0I1E8Zco6CxGax0Q6BodfoeVROOj9vvwTNWpwBCG3iFc/Y
	mbH6RhLb2ftK51sjLieiPYX7T0IPq1V7WLODlYKgvg66dPSLYC6ZFaDTo4rx+kg+WDcTOI4M2j0
	tmqzxdRXD+FqmEv4hJ5GTY7/h/W4nCLfNxU2LkvUATdZ8H1Sbf3TZOEaWfTDZp34k1LD11i5a0V
	qrGxGZ2C3tkJ13ufQM2GglvuPYPQFJ2br6DXuE/lpfhZ6A2z7r0tZiFD3/D5v9o9O9qe+LOUtN9
	xOrukPHa4JLfmFeIcATKi8OPnuy46PLsoU5
X-Received: by 2002:a05:622a:453:b0:537:af99:b562 with SMTP id
 d75a77b69052e-55e38d7e885mr215019331cf.47.1796747264516; Tue, 08 Dec 2026
 08:27:44 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208160626.17200-1-ms1qaz@gmail.com> <20261208160626.17200-2-ms1qaz@gmail.com>
 <981d4d69-7636-48d7-818e-3968f17fe290@rowland.harvard.edu>
In-Reply-To: <981d4d69-7636-48d7-818e-3968f17fe290@rowland.harvard.edu>
From: Mateusz Sikora <ms1qaz@gmail.com>
Date: Tue, 8 Dec 2026 17:27:32 +0100
X-Gm-Features: Aa3M54om5YeH3bdswm_F760V3a0auu3wLaQip_kLorNndKlyk4HzDz_xdjTifgQ
Message-ID: <CAJVRaEUaMBCnxB2zFup-siSjEW4eOLvznLZeXOHDe1q7K7F8tQ@mail.gmail.com>
Subject: Re: [PATCH v3 1/5] USB: core: add helpers to kill and poison several
 urbs at once
To: Alan Stern <stern@rowland.harvard.edu>
Cc: Johan Hovold <johan@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Oliver Neukum <oneukum@suse.com>, linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 08, 2026 at 11:18:58AM -0500, Alan Stern wrote:
> On Tue, Dec 08, 2026 at 05:06:22PM +0100, Mateusz Sikora wrote:
> > + for (i = 0; i < count; i++)
> > + usb_block_urb(urbs[i]);
>
> Does the order matter here?  I don't know; I haven't given much thought
> to the question.

I don't think so. Blocking only makes a resubmission fail with -EPERM,
and nothing is unlinked until all of them are blocked. An urb that is
resubmitted before its block is in flight again and gets unlinked in
the next loop.

> > + if (urb && urb->dev && urb->ep)
> > + usb_hcd_unlink_urb(urb, -ENOENT);
>
> But it certainly does matter here.  URBs should be unlinked in reverse
> order.

You're right, thanks. v4 will unlink them from the last one in the
array to the first, as usb_kill_anchored_urbs() does, and the
kernel-doc will say so.

For the two users in this series it narrows the problem rather than
closing it: their read urbs are resubmitted as they complete, so the
array order is not the order on the endpoint. With 32-byte urbs as in
ch341 nothing can be cut, but cdc-acm reads two packets per urb. Killing
them one at a time, as now, has the same problem with a frame per urb
as the window. I'll wait a few days for other comments before sending
v4.

Mateusz
