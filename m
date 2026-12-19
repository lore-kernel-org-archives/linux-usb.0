Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797689391;
	b=5Z/F4bPvXVyQzwjEC1wsV5iW5ks0mc5+FvGu+auFaLoiQ3ObmXNKyKAls+LyQoYcPvvb
	 uEe8p0kVCACmeleP4P8OZB911hz82dLMFDxuSUZR7iinJTwMowda8soL6AErDssfA7mzM
	 N582RVIQEiGQ4khtqmohceyUS3ECch7sg65EPW/I8KiQImXM/h/xZoigTohu2ORjgF/TC
	 cU600zCSZhvKln7jHdL6qnFjEyzdvv0cxjJXlOsXoxpMHS3+k15myasgsDqn/TGIp+VJT
	 ab8OJVH+nbPkPlJJOD+z82mxbsVotvgO4nBj0uRuG9zSm3VXA0vbbmz9HYWhAkFhZDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797689391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=irqQnzyBhSI02i2yBVxL7dVVbq3W5Y/vNTZex6489mI=;
	b=WKqcdW9bNMTrZPPdzpuADOnQ0HwhB5Xh8EqxpNmlORjpedL06kdTWxUiSiYDzG1ccIpK
	 PWrO092i88FIM4pwkp+kja1S2shfmc6I/MP7boOWjpPHycE9CTTmuk0EG12z7S3TQW1Ab
	 Gk9u1dKivVNmLadADhDq87ZPygTfLh/W7//trGEt10Mo6TaCafQWWzVufF+wrObqTir5m
	 O/bvy3D1Y6wQ3OBZnLtG4PYkyGsNHA0Z3u30C2lp0RwWPv1ThgdYb7wWHb3M4eMh/JyXx
	 KkWlpnI6qqrRzGaVoC0/KYQeSy1NzfqxUeXTgpcUrZwi6SuyBv3c8+EYuy3JDxpkJ9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=mina86.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s9BI3SpJ;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D33F3606A32F
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 14:09:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D33F3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=mina86.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s9BI3SpJ
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c559e9bf774so409129866b.2
        for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 06:09:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797689389; x=1798294189; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:sender:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=irqQnzyBhSI02i2yBVxL7dVVbq3W5Y/vNTZex6489mI=;
        b=s9BI3SpJk2BsqFdE/kjpU3cDvDm45GGpfXTlOFKg0VOC/h0BUDxs6kE89UZZzc/3xg
         TbZHzh9IvncSX9icVqGqn3q40tEOenB3ULPwEQqaBQAMUrvOftQF7Bmm6VipfupMa9l5
         /DnOdyF5kqALLxH5oNiDg1+h2u0YbAqSg1hg82JC/uPDO9EOrfPWSM5YFnP6C7IFOWKd
         DHxMvdtqTTAP+rLM3eBHe3kcRztIhKS7bat0NIWMEXdDvbxexHjrUUpwBltIKPTHQSv1
         L5RvPGuF3VZmbULtlGDNxgJRT0lHsSlIvtLEd5i1L+UKBBdzWDmDiMzwKQOSvkrCBRBN
         pvwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797689389; x=1798294189;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=irqQnzyBhSI02i2yBVxL7dVVbq3W5Y/vNTZex6489mI=;
        b=Uic4AW2knE5IWIjXcpz2+lqHfnHJDVm2I5Ov1DiInCeMcJRK0ZC1LmT1SXx4Fej91i
         BsqMoOixvmxj+qUZRMrjyzyoaG1sG15PCMAl9RJbfxIc/DfSu33sRd1Oo+eBlEXTIHfL
         p2GFGQMiu2Xy3w4Sj/S1nCmFwimkvZMZ9aHjsaGFc6TcSbhOzyjfQc7G1J7yAHqfOIE/
         Kid2eKEWEel3WO5SKfuYNyDObATTFpegeIaFY9DB/dv0adaI97y43BwpXBxxE6Ubv/VF
         o7FR24LRiQa57K53dtzQuAKMxZl/X+vax7IDimA94+Ebc+QsuVg1TXCTAWc0ZmeV2y0d
         1+7g==
X-Gm-Message-State: AB4q+uEm11TFNgljM1py8+J40jynV6rLqfZ89tFBYQKcmcbG65NDxyog
	qFbTWaJvG8H3S7+y4x9LTxWgwaJtfEcvfln3YCYPFrebJTgtTh1e1J7r
X-Gm-Gg: AZFdTZfvhM0HgL4ewfGccyaAziF/TLkXnT66eIA/Wnx+c2I7ror6/C59nac8GKfwYi5
	iyy4DBDltjy82QWX6DZYNa76G+0P8FhpkIFRGP0KAdlnSOOIgwZ5PCwAPgj1UleDcYvf5x9zhs5
	mQsebMFYmXdov5vZNWeBWaCT7DAIT3GtHwgFPSy3mJVkiZpdZ6FnEzH1Hvh9kBVT0I3zrUq9l3L
	ptIZgeIvBIUy76UtnLIczOlRNTSqyRDXjTPEe+aCP5ThBIWLqKiIZmGXZT9XU4Oc8cG7/Jpkd1V
	vRsIkJOU3VNno4/fi8TlnrWiuTsrrasXDmlTAh426hSjR1Hygv+lsjX6I8k0lJnGJHfx5fR9r2M
	tAEk0+/xkaqXL/dg5qlP4dSUj5qm9JOAGMeCqRwjqK9AQ3DhiAXYjVHYrA6d82nP0UvnWV5vB3y
	fHq1dL7VzdhSAgANxWKPAz9yx+E5dpDiHbkUL6i4fxxnbhdIXhBISAtUIeNIqTwD2Yr7rcOcPFL
	G/CGqCXPkEXAc+V27J+Iokc7WxIA1jRMtecS/h0fahhOT5vvVFXhpaUUKGm1mdxwJoLMMffBqEf
	Vk1SFRbgqQzS2hZPzTqV2ClqeV9QBwxZbTl3RI6/T9oGt1YFb+ENKf+I0mcuby0DH1OML8UWpSM
	0
X-Received: by 2002:a17:907:f496:b0:c3f:c878:7c1d with SMTP id a640c23a62f3a-c599c55aa45mr92904766b.9.1797689388943;
        Sat, 19 Dec 2026 06:09:48 -0800 (PST)
Received: from erwin (109241130011.warszawa.vectranet.pl. [109.241.130.11])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65f07esm41875066b.82.2026.12.19.06.09.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 06:09:48 -0800 (PST)
Sender: =?UTF-8?Q?Micha=C5=82_Nazarewicz?= <mnazarewicz@gmail.com>
From: =?utf-8?Q?Micha=C5=82?= Nazarewicz <mina86@mina86.com>
To: Joshua Crofts <crofts@kernel.org>, Neill Kapron <nkapron@google.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Felipe Balbi
 <balbi@ti.com>, Andrzej Pietrasiewicz <andrzej.p@samsung.com>
Cc: linux-usb@vger.kernel.org, stable@vger.kernel.org, Joshua Crofts
 <crofts@kernel.org>
Subject: Re: [PATCH] usb: gadget: f_rndis: prevent double-free of OS
 descriptor table
In-Reply-To: <20261219-usb-rndis-double-free-v1-1-820c88ed226f@kernel.org>
References: <20261219-usb-rndis-double-free-v1-1-820c88ed226f@kernel.org>
Date: Sat, 19 Dec 2026 15:09:47 +0100
Message-ID: <4wj09psc73rie80nn96i6gw1@mina86.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19 2026, Joshua Crofts wrote:
> rndis_bind() only allocates f->os_desc_table when cdev->use_os_string is
> enabled, while rndis_unbind() frees it and resets f->os_desc_n to 0
> without clearing f->os_desc_table.
>
> Because ConfigFS reuses the same usb_function across bind/unbind cycles,
> if os_desc/use is toggled from enabled to disabled between binds,
> rndis_bind() skips the allocation and leaves f->os_desc_table dangling.
> A subsequent rndis_unbind() then frees the stale pointer again, causing
> a double-free.
>
> Set f->os_desc_table to NULL after freeing it in rndis_unbind().
>
> Fixes: de7a8d2d534f ("usb: gadget: f_rndis: OS descriptors support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Joshua Crofts <crofts@kernel.org>

Acked-by: Micha=C5=82 Nazarewicz <mina86@mina86.com>

> ---
>  drivers/usb/gadget/function/f_rndis.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/usb/gadget/function/f_rndis.c b/drivers/usb/gadget/f=
unction/f_rndis.c
> index 7de1c5f8e326..b9e4dff9a12c 100644
> --- a/drivers/usb/gadget/function/f_rndis.c
> +++ b/drivers/usb/gadget/function/f_rndis.c
> @@ -949,6 +949,7 @@ static void rndis_unbind(struct usb_configuration *c,=
 struct usb_function *f)
>  	rndis_opts =3D container_of(f->fi, struct f_rndis_opts, func_inst);
>=20=20
>  	kfree(f->os_desc_table);
> +	f->os_desc_table =3D NULL;
>  	f->os_desc_n =3D 0;
>  	usb_free_all_descriptors(f);
>=20=20
>
> ---
> base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
> change-id: 20261219-usb-rndis-double-free-03b553eb1b6e
>
> Best regards,

--=20
Best regards
=E3=83=9F=E3=83=8F=E3=82=A6 =E2=80=9C=F0=9D=93=B6=F0=9D=93=B2=F0=9D=93=B7=
=F0=9D=93=AA86=E2=80=9D =E3=83=8A=E3=82=B6=E3=83=AC=E3=83=B4=E3=82=A3=E3=83=
=84
=C2=ABIf at first you don=E2=80=99t succeed, give up skydiving=C2=BB
