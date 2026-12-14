Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797211287;
	b=qQQAuBoAQAsarCJQGSSoHsS3fNxX4w2lnDmAfdHtdS9NF3scjKBsmbe4wyvoBiq5H9mX
	 rOnzzQzEudUu9vlNoQgKdSXm4HHBD5IKIcotFYpDkq84MJxhCagklu8ClFNwkpyLsLile
	 31dXeIzJwTFDutnR3mycvhB5hVxCwlSSUu8sHbqqG4z2FecO2D04wF22+zW8Hh1SsWEi6
	 wZ9cEsZyybIUNqnFgIkvbAc1Uj7JTO1fVrs7ipEvgMGIxBP17liKgqe1lSd9nQvyRDrHe
	 cOlY/vqlcr0ek9sJ/YQlibYbAaGZZE8fR8CY+YossChW7VGfv5WpWC1CUkhVkrGL9yA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Oy5f2GjqghVRHqUoMjMznABaNx4srqPWX1t+7pGDzvU=;
	b=r2MEBdSFqYDd1fnqp5FC7CSboaNOAlNIuDWIBlpFt/Zf4SXxAaPxIsWqmjZZGiRzwCX9
	 Ij+i9Yi5xbsx34WnkL135BBzcpKyyZuxk9e0gY0OOuXI72Zzli945bYOWB/dbexVa4uMg
	 lO3FC6uwTHtR0fsbLkXNypXMUaWricgyV6PRt/zNj1o9iqaX5svCVuBCRfyxV3isYk91p
	 cfJLK2cJpa5OHE7N+eTo4nGGv/UFTVJPblLBvwBpkgaUy2SPNvrcsyUOSB3LmcKBD7hv1
	 GYkrgbYQdoNAj88VoVTndg/FiCB/kxK2X6WNxJ2FhJZ4wIJiZzmSYhQf5cfWPBY0drg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gfFhCHn3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93F6C606A336
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 01:21:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93F6C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gfFhCHn3
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c55e81a4f7aso294839966b.2
        for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 17:21:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797211285; cv=none;
        d=google.com; s=arc-20260327;
        b=YCWQyhVNQTfJbsEEvZwO10yWOVehD25ZBA2ACbGykdkbBbRnMxmzDDlXGTZYn3lObM
         6K5oe4v1G7Oxn2MaU0hoEXygaW9gGBoUVE3zYwV9zFiLdkjN5A4W9ctXTBU41sbbdP/7
         f/hoXxlXbwfmcFc02rPJgtrI1FT/0mPeL45nMcOJb8xD72RAgaU1FWaaJnwBpSxNvPQ2
         Bwx3Zm3aqRqvqmSOUR0wlcI0SAaDszn5k+SGmCcq6RCtAi7AlnYxpAK9+COyDAZ/9ZCE
         S/4YZjrLqYSqsUXyr0DAOglCpkmXzhCM9G5d+Dm81v9vwu5C+zb7yRsnC7QwOrF6MK68
         788Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Oy5f2GjqghVRHqUoMjMznABaNx4srqPWX1t+7pGDzvU=;
        fh=tDEOZgtM1I+4CYHVrb6Y9BlQbKTntCsZHMcm9Ly+fm8=;
        b=qpvAfTXQ/6fM3a1SSluktV4EUkULlLmIWedPeMaoG2We191Lt+9lJ9O3RP6Zh+DM4U
         OnGa7Dknrm6zfz8k64B/chIrOUuIBrtvniwcR1YOHpIPaBuubXiRIbmZb88h/FNoiBR3
         vfgr51V35+T4yv5nAaVwCcY0058xP6Jy5V6NJsdIxaaAZ3/Xq5iUbeoXPmdv+pv2sYGV
         MOmpno7xXK7NQYG5mWU6GPXTed/lMAOrYCggHBlGEVkTOsfY23HMTLJDDM1doSRzDotu
         zrgOcYJbTKJDzHRANpC16D/XKknB1rOJtjICQ/IkSZx5OEoxMzD2OggNDudZ9xVHiPm1
         n7uA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797211285; x=1797816085; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Oy5f2GjqghVRHqUoMjMznABaNx4srqPWX1t+7pGDzvU=;
        b=gfFhCHn3NpwngecGqu50rdu5H6BwagN9g3s/OrvSWi+QHFWWSpElCzgCoD49brkJKg
         Rc4S7mkG8cUj4aUNTg50+6RjQNaAtBguzOTbzyopTa0NBusYxLFDix+GRR4yC3F3DyW/
         OeLmVYDTqgo9MvdIQF2TV/NIXqP7yVD9Fr2Q1U5MygGIN79p6YP7RYAqvh31dgqS3ERf
         4Qyh4z2SNK83oErcML2qME15nBWcvVM8IcTGptTcdo6sMWXRNBj1ZpyzAEl86QDn8SiW
         9ac1lxyU+Xo2lOR3kdoXasrQ96Zq9PArK0Cyc0Wn8MhTEBYxILJz/tF2yAnUOQWBa9OL
         NDkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797211285; x=1797816085;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Oy5f2GjqghVRHqUoMjMznABaNx4srqPWX1t+7pGDzvU=;
        b=PDq5CR+NWWYSfjbzLH54/HsB3qU0DEUTWsL3xwgqxajxoX+GBuP6qA3eckCr/Hztub
         gTZEUDFlwpmEZ3z2R0bmP6GUCLJnraI88f38yW8i0FV/BCaVmL1bbdXLrUNVhv3Golo7
         LLucKb3OhRJ56BgIgLJp2e6TOPiNZug4LudszK0JFup/ueDq/S647wRZrGUVvZ0caI4l
         MMMSTEL1hxHm19Ze+1rtJgBUsMllgGO8m3G3VqR6G5QnumlROWgb9LuZkYdJApKW0V5x
         8ZtvN3n3KO96ko87TBPOHR0LtCYZN+cqkhWRonXaIlwuEkc3+oMqf8CLmPYNSz4aEL5M
         +IOw==
X-Forwarded-Encrypted: i=1; AL+hErH5BXOWLIZ7LAKasB2ld3ir1yC7oE9YxkkYgmElprqPR18iCw8ryewBu4tFz4z5Is6s3E163NJaIbw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ZtYv01wWT++B1mtaEkYed69a+pfZWZMXtQnSrJ+1bFdnU2hr1
	lATKk9NYiZ8mesr7s/gFigDycQGDvJX3Dx9+mWkQOUgliRcfLrcwBroATLN/F8F3chqY3DuO3F7
	VOJcQcsCuP7a/5NZ2fM4rfiZTYW4AD94=
X-Gm-Gg: AZFdTZdKEnLEIjbmzXbuZGhg5I0EN9pgXyUw1oeBEVF83tmQVqzFxEtipwNrr9zm/GM
	A6NsnWKVLq7taPq7a/B/e2t/0SCbzzZQVl0pfY+Xow5zlUcVDzWgFyXbeSUMBCCHTH8k4gnfjMU
	OmfVaudoLBhMiIBGdA6H/us15lqAFCu+jeEkg6HUyDv9GHXYz/qqGQqkDrZNKEyUGLQEP3EQlsk
	RS7XXKqqJ8zapzrhjIH/Eh2GdED9qFv9popXWTNiJ8l3a9Wq+DGlk85KI3thWUSjwNvHb9iTBMg
	V1rYJcAyMiLdFvJ3dpJSt+U+13MdVQ9pYPbnUYj52IwEDEbLpikrCFIC8mwuCM228PPwuuw2nSO
	CwN/a/aFn2t3c9VWHzkNQlZ/8E9QWaIuBTlIzadi0QuqQtah5oUym1Der/QR9v6PVRaHkylmcRx
	QuW7ZtZK8dC7TOwDaWPwIg00/Cml75m5Zr+jh4Nsop1W3e3CTs8y5H/8CSlVdd
X-Received: by 2002:a17:907:7ba6:b0:c50:95a4:d2d9 with SMTP id
 a640c23a62f3a-c55f3a03f3cmr269204166b.49.1797211284590; Sun, 13 Dec 2026
 17:21:24 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAFV4Y8cdXrouhKZ_EaRD9T64gAZkggjeO9mkDVRzaBRdPAd6Rg@mail.gmail.com>
 <2026121304-likeness-jester-8562@gregkh>
In-Reply-To: <2026121304-likeness-jester-8562@gregkh>
From: esky-sh service <service.esky.sh@gmail.com>
Date: Mon, 14 Dec 2026 09:21:12 +0800
X-Gm-Features: Aa3M54raxaLhFrhWBB4dssFq5TSgABzgo6pn3io_4TLO6A4nGilw_ALmdShX4Xo
Message-ID: <CAFV4Y8dDwT5NfnC5HA2oU+s+L5Ph+OaGA2zEfOz1CBFxLHuPVg@mail.gmail.com>
Subject: Re: Allwinner V3s USB gadget DMA support and implementation guidance
To: Greg KH <greg@kroah.com>
Cc: linux-sunxi@lists.linux.dev, linux-usb@vger.kernel.org, b-liu@ti.com, 
	samuel@sholland.org, jernej.skrabec@gmail.com, wens@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Greg,

Thank you for the clarification. I understand that Linux 5.2 is
obsolete and that upstream development should be based on a current
mainline tree. I am willing to do the porting work on a current
mainline kernel.

My goal is to add USB gadget DMA support for the Allwinner V3s, using
the vendor BSP implementations as a hardware reference, and improve
the throughput from the approximately 10 MB/s I currently measure.
Before starting, I am hoping to get some guidance from people familiar
with the V3s platform.

Do you know whether the Allwinner/sunxi maintainers have already
started similar work, or whether there have been previous attempts or
discussions? If so, could you point me to them or suggest whom I
should contact? I would also appreciate any advice on the best place
to begin in the mainline MUSB driver.

Regards
Weidong

Greg KH <greg@kroah.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=8813=E6=97=A5=E5=91=
=A8=E6=97=A5 17:21=E5=86=99=E9=81=93=EF=BC=9A
>
> On Sun, Dec 13, 2026 at 10:55:50AM +0800, esky-sh service wrote:
> > Hello,
> >
> > I am working on USB gadget performance on an Allwinner V3s board.
> > With a Linux 5.2-based kernel and a FunctionFS application, I
> > currently measure about 10 MB/s. My target is at least 20 MB/s.
>
> Please note, 5.2.y is a very old and obsolete kernel and full of
> thousands of known vulnerabilites.  Please use a newer kernel tree if
> you wish to get help from the kernel community, otherwise please work
> with the company that provides you with this kernel version as you are
> paying for support from them.
>
> good luck!
>
> greg k-h
