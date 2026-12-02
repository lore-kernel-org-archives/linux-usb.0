Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796178288;
	b=skVFoU62M9PwKN0l6B9sasj9w3HqbyWDiTb83r42CqsgKOFObqeMZYGFpauzFq8iXJ0X
	 wYIl1m0rkctqx9Jf1nLVIDvO8cA+l2BhDDUHSerf0TTKykKnyhiGdyOFrBqQb3KuPXR+k
	 TUxzGOh+nR5DG4PNJDZ+I+I7yPTyVndqR+Te2NY2WchU4zNgnzwIeQinYYkYU/rJr6aOP
	 kMS8M56fkgFFVzvb43yCV1Xr3KtLEsEW65+TGzV9Ha6O9GztP3GbAvKubi9iZQpn9Qe1M
	 oifNv5X6ZgMN1uql250JKeqDgDDi+eDfMKOKZp6IfMqi/98tXQq6ToFEDddcm8DutTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796178288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/h2r7Q2AHmiNM8Xxr+YK/zlx9yKgWJdVZ0P4BEIrxK8=;
	b=LcSSvDbvJQIBjSPoPbJYAkp2AbIlMYgFeXfq1vGKgrZWzDnPqb4nMagXpHA/drVMpxpo
	 SjYIK32NHZU0apRlkS+uCwdMnAUAU8n9HkY9VnnTXoXd8+HGDGPa1f9xWWCfzSZYRsrMu
	 swj2l+h3R8OhCVtKpWoFgioW9vVpmXD1Y9gaZMDCRoQa6FmyheD9kGwd/L8s0kcKUw4zv
	 LbqLWrZxH5kGccg0k0OV9nY3aopvSHDCOz2T+oD6xP7RF1NIzr9mXHaKCNIL6vKYYjFjj
	 Mo8D+eU+56dAnRowxo3a+Gf5WsJgwsuY/1IUh4WRlL1pHLcwisKs81hI9efDqWGe25Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=trailofbits.com;
	spf=pass smtp.mailfrom=trailofbits.com;
	dkim=pass header.d=trailofbits.com header.i=@trailofbits.com header.a=rsa-sha256 header.s=google header.b=FVeUw+uL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06BDF606A31A
	for <linux-usb@vger.kernel.org>; Wed,  2 Dec 2026 02:24:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06BDF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=trailofbits.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=trailofbits.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=trailofbits.com header.i=@trailofbits.com header.a=rsa-sha256 header.s=google header.b=FVeUw+uL
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a32576da88so7216824f8f.3
        for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 18:24:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796178286; cv=none;
        d=google.com; s=arc-20260327;
        b=R0bymiUswicPMgM92H5BOwYM0FQgcoDzVT+wvabZJbPRMG5H31g7cDc1ueMrh/6IZU
         9jONOU5UWidPGUiM1MXx0pfaY9lTtc84twlbLwH20Zw3XzggC8rv+E4mXhkDpmuxFcv9
         fXuU2AScqNot9m12hr5At1NtOpw5vwfyJiFrWfgJWBzc7GYORD1fVWpYGAXtXrS+oZrI
         nRJZQmopKF5CYeZaA0e1Iear7wRq0dLxRQEMciNFe9x9oarzE8ZQxtGor94F/uH8Aug/
         xbeFCnDGfCjw7Jt9SasXAvjW2uii8dqrgZel/qkGXPeJ3oLuvMF5azN83D8lqSDTEn2s
         V4WQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/h2r7Q2AHmiNM8Xxr+YK/zlx9yKgWJdVZ0P4BEIrxK8=;
        fh=ntQGonK/lagvxULB56NyAyinbPzPF0Jtrq29fg7D1Ck=;
        b=OUN0VL2nzM3hYXvkDZQuc6laRlU+y3vD6uEQrxOGLwcXwoPlc5VpoWBh2AiN1bz9jC
         XOxnFmW3XWf5trqAOri7ODH52sUqyQ6gq4GtTrQGOyJdwa/+b9lXb9CEKlOw1UY2Hfvb
         4Yg3mimQT1cP+Avq6VLXh6Wtmljmbb7SE5/z9OTOJNhL8tCl26OQ6yzhjK7rmBeMnZr8
         AKCcQX3qGAd4sirmk621ljQpvQqPSsLYnMarbyjhg9AYqSfApQ2bVfV1tZ+NxCY308Ak
         SmXuV98tPUPyvp2GTQr6/UMVOwAMYR1z+t+NfNXJTUD+LAw407KU4mHWfHeeOFY80RAo
         FQfQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=trailofbits.com; s=google; t=1796178286; x=1796783086; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/h2r7Q2AHmiNM8Xxr+YK/zlx9yKgWJdVZ0P4BEIrxK8=;
        b=FVeUw+uLI5GiVuLSve/OTkWb39SVqoBQuJAWYzoCoo+pDSzntKVJ4WiQzug+VrGiN1
         1SvN1IRNcTTUiE227cwyQjxrosw4TkoZ8QxUxEisECSSdt2sdoHzkWUjofej8SkvJV8g
         XXnQ394EVUSqY8fFQZtPrfoy1f3J3vbFJqiC2clIeh6lj+wa6fASdiuHAW+S3rUIEUtK
         myTCdihhX21BBgNtMIR+DIOx7X1I4uNpindehOsDClDDYdsEQ0JoC32IYfyibS18/nOI
         8pG072W/Ni+mdXgcerDIPG3q3tqcTr76sCHZqpuTnvFtx2+ZjkTs2H7qFTvwxtB58wMH
         au6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796178286; x=1796783086;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/h2r7Q2AHmiNM8Xxr+YK/zlx9yKgWJdVZ0P4BEIrxK8=;
        b=cqWSAaK1sAiQOpoNV9lPhpvuibNhn0AteC/YDGIKc0Mqa11YevVJnSWkRH0/JmmYis
         uxG2U5sw9oMXl/F9nDPNtGZahdUBQw8TREBvM0HC7UZIs+MvVUgex7WNPCz4g+pWl7zZ
         TL7Je8G1IbUz0O7FgONbXqIKlv85+iVLGTBUi1/DzMBPCZk4lwKrLNotVhrgRS8t60zG
         obWBBpjtVnEBVAqp7ngj1n2girztTKfy5kixUyAlFuJWDG2QhjMLhP68xkr1PyLMTrgs
         gyKlxU90hB4sgPxDcsord/cEOt6t+AUT4vlNLf59pwEhGXvlMPgt0eoLK9H5zEUuA+Ey
         nPMA==
X-Forwarded-Encrypted: i=1; AL+hErEt/mkgjDbYjsQrwjFzuGVO9sjaHf9x2dQ1alAFZjWx81xGACnOr/CKHDoXok+fYbVRaPofROU67tU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/EJJpKF/Tme1zd3k90Ej3IlcMJVWnTZTNftqDP8OQUeE77AuSZ
	mmsf44HOPWboEtLE3gdmPL7dzcClaNj//T9UI+czsjljI1elwTHAnGXu/gkw9ZKRiYc/LUNSHyR
	nLfIWEmSYQYYd3dkJfrJUG3klBZYPXpBttqz86/jnEQ==
X-Gm-Gg: AZFdTZcc2PA67pPOKlUwFE6WFdx5FDldyFEy0S/Xzr6TMtDnoSs1BjDXikw6jvXhyyB
	g1C5487lwRGzI62QId+DHssAUlDLlYOena+r/oVd37F7F70eBEGaSCVaXi5hdS1hyJDrMt+xia1
	UX2Bf8is+DkX1xJlhyob4FSwa0G1mgGbUxrlGdqNNvObExjn5edee+7+DxaLpCrk9dddgbGmDrC
	GqFoep+yC10URxxrDYgjgq9EkxtdpZrfBEiRS5QnAqiR4nvD3sQ1/cbWIJf3lzf48NEFTCEW40i
	5K46xF5gjJIdFiUeGganGmH/aYNv5BCtDYN/X5JCOvfkjwFZW8yHIHLiSiydDeu/JaPY77biubx
	kws4mdAdQOrCMOjXac8jv36A4wzHnC5y6+iB3WWurVBCaTL/VluqXEV33jtclrG7SCLgqBJCUhY
	5t0ON/N2s6RdWZfT8bbCfMC7MOfg==
X-Received: by 2002:adf:e197:0:b0:48e:7a41:d78e with SMTP id
 ffacd0b85a97d-4abb36787bamr67430319f8f.19.1796178286167; Tue, 01 Dec 2026
 18:24:46 -0800 (PST)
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
 <20261201224521.11feb037.michal.pecio@gmail.com>
In-Reply-To: <20261201224521.11feb037.michal.pecio@gmail.com>
From: Artem Dinaburg <artem@trailofbits.com>
Date: Tue, 1 Dec 2026 21:24:10 -0500
X-Gm-Features: Aa3M54rdPE6Z20K5SvdttNOYlaSbosxHnEAB04XJ3nt7IlB_c43R8cy3OcTbfaE
Message-ID: <CAP3zxaDTVvO=81f_Gjwc6N8HeQi3Z96nB5RrJzfQC1-TyBDBKw@mail.gmail.com>
Subject: Re: [PATCH] usb: xhci: reject bulk transfers beyond mapped scatterlists
To: Michal Pecio <michal.pecio@gmail.com>
Cc: mathias.nyman@intel.com, stern@rowland.harvard.edu, 
	gregkh@linuxfoundation.org, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Michal wrote:
> Which one and how exactly?
>
> That's a driver bug, albeit one which could conceivably
> be triggered by a nonconforming device.

Hi Michal,

The driver is shuttle_usbat. For device-to-host commands other than
READ_10 and READ_CD, usbat_hp8200e_transport() reads the response
length from the device's LBA_ME/LBA_HI registers and passes it to
usbat_read_block() without comparing it to scsi_bufflen(srb). A device
that reports 255 bytes for a 36-byte INQUIRY gets usb_sg_init() called
with a length larger than the scatterlist. We are working on a fix for
that driver.

The URB is still invalid, though, and usb_submit_urb() already rejects
other invalid SG URBs (the maxpacket check in that same branch). An URB
whose length exceeds its scatterlist should be rejected there too. Both
the driver and usb_submit_urb() need fixing, so I was going to send the
core check as v2.

Thanks,
Artem Dinaburg

On Tue, Dec 1, 2026 at 4:45=E2=80=AFPM Michal Pecio <michal.pecio@gmail.com=
> wrote:
>
> On Tue,  1 Dec 2026 15:24:40 -0500, Artem Dinaburg wrote:
> > A bulk or interrupt URB can request more bytes than its mapped
> > scatterlist covers. count_sg_trbs_needed() counts only the mapped
> > entries, but xhci_queue_bulk_tx() queues TRBs until the requested lengt=
h
> > is reached. After the final entry it continues from the last DMA addres=
s
> > and length, so the controller transfers data outside the mapping.
> >
> > A USB device can cause this mismatch.
>
> Which one and how exactly?
>
> That's a driver bug, albeit one which could conceivably
> be triggered by a nonconforming device.
>
> Regards,
> Michal
