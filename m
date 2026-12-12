Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797053024;
	b=4J7SgK/xfwcw/9YV9upvUpQzlJoRqpjs94rHK1oiSeiILbTu/aZzF12NwSWqjFrwNsvt
	 rXw3jrydin26qiVWNUUnOHme8aFOe6l0WNtq053c66puhEIjzJxN7BGVy7q0Pgia1wCai
	 CMlhZeH6k06cBd+ohH3c1/MVPmCcPcUEJNvM6OGhr/d1GYS8XIia0pw/S2Yex4hq458Jz
	 auFwyUwxC9OumA6hCCKq4HSotbKI5JE5HgncwT22AY3gN3Debrn0KnUE8FVOdJau4w4dc
	 VoQaUsER9UvrAxLvStIPl9ojz8i5hTOoriR0F4e1XOVsumISAL3EBPPwyGII6hXUeeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797053024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hucunF2JNfgXcO0czS5sEM4BsJvNgIesqiHuXPyQskc=;
	b=HTJAZIlF/WPJFbmcGfP7WOg6SdHbPK25/P3EEsnx+RvaiqPv4Ee7asWbOlrlxYzDMuAA
	 Z4S5qCQnMxxZ0/0/R0A7h/Gq6DygxgqWgjpk/X/uDzPee/wH1JU9N5DnhqVhds3GpVa0b
	 zvfDlT1FypWkm6zt7btLhSicYEQUL2KO5YYo7HRqw3z8790aFi9pVpRlcRVlKaDlYllW0
	 heLj4ArQorNxq7FIHFCzeGXjgqrHTqxoY4ZaDgASBk11XqMm39GlbRp9FFdqdDNxklOXQ
	 8XgsyaJBuVr07kijsLLGCZExYv6WmkYzrtSXViXRcTTGE6fw2LeA6mV3Gye1TVZYPBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=YyTCQfau;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A496606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 05:23:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A496606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=YyTCQfau
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so1287749a12.0
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 21:23:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797053023; x=1797657823; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hucunF2JNfgXcO0czS5sEM4BsJvNgIesqiHuXPyQskc=;
        b=YyTCQfauVBqPsv2rnh4KpAkMMkxr1lI4yf3lKwT4X+UJp68OSXQlmApu0NHSrwir8b
         SH62dcKbaDETUyFbuA3I2KfY8/fn+IGyyUBbZSR37r72M4Po+v/2gHqcQ1meT7/pMdz/
         bDfRi37+CxCr1l1B0bDtJUiJSKU1lnJITlH0E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797053023; x=1797657823;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hucunF2JNfgXcO0czS5sEM4BsJvNgIesqiHuXPyQskc=;
        b=sVk77e+nnJnGB2VXtGvoqx+mjFIvteCgiV/qfHNFtrDh1NPxQRIGCR2zjcM1+18gBT
         hn5XflR3tAANLlm+Be9XDsdGSPxKCcuEpilJHirEIOaSEAtTjvwyo7nzQIbvWvorfDds
         uf6cfrx/4vhaJwsJE+MUiBSiAAKMSlXErcetLhM6a2c+dARNoDkj82gD6Tyn3CAfBAf7
         fKPoCEmqQSM+hGFvw9sje5itIz6M8rwfSoGBvXDkyvBVurPIl+ALhrKzyMbzSEsUf5G+
         LL83faKZIq5Io5r1SbzHwLthycDG6er6wQjKZ2CfBEwnIQtodK+PBka5oU8NQvKEDOJp
         vWZg==
X-Forwarded-Encrypted: i=1; AL+hErGgmHc9FCKhR5z8AhBULHMfAVVnOxpshQ7wG+ttarDUFfZKTWcXwJbi3W/VefrR+vAFSA6Azerixx0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/DKlxSkNZrbNUZf11od5gMVnKtrUq7uDd3Vm491KnIYrMXgSxa
	Iffc/Y03VUO5BlbTHDL7fpjX955YGwbh9ETBnglq6hOqjkL7IK7i9CKN05O3jVGakvTGFIfU003
	wGsU=
X-Gm-Gg: AZFdTZecCAYkOfwOSFZguDs9VCG4TY+8jrWCgfpdnjUR4+lYgxz5CrSebUj9GNY+FmZ
	lNq0/vcwj+cU5o0T31/tsVdxKj0GIF26owj2v2YHGSP6nqvJpgEVJKSK+OZEJwT9b5AOrMkA9Dd
	es6+qZ/jOlfJcd+N9JKLHv1VtOCnrM7Pvdg9b/8lU3kd9KrF9fac6DBUqIA6KZ6Nhw/WKNDUBLO
	39RjTRwJI9tsCKgIjaUovpYBVdtxoI65yEoKrfZw7v9cZ1OUKXNfxy0sFpKqdRp10U5Y7lO2kxe
	1ZrqcPia3lGRF5qNsS0Vh5i0UspG1SdRm+qweV30pHoK+m9wDSa0dfblQsC+ilEh/GJbyUu83Lf
	9vwxxwG1IxSH7wj6kZYwa7aDhpaPPHO+dOjZYrVeCgTNtUFTUaP3mOiM4FjiD+EFcwY9pLY6tcD
	jNguMx5nWRpHvcRfTvOvlrGHcCGGhLQ2W8MrFj2MHS1mVagOvNa+Doz7g5CamQ/udJi7HKQ5j8o
	H3dVqE1Z8RihrkbFuXFhM7zJEIufhEX/KlhgCQengWJCQekJtrthh+DAcztIbNBCp3xk3YBxhhC
	6s9UngxLkvLQjtsy6PgEX/p+CJ1/mfDIFLZQCs7NR10Slu6TqczZBr8xYNYZiouAzjo=
X-Received: by 2002:a05:6a21:2d91:b0:41d:5759:e014 with SMTP id adf61e73a8af0-41f342a932bmr5528065637.70.1797053023413;
        Fri, 11 Dec 2026 21:23:43 -0800 (PST)
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com. [74.125.82.179])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195c72fe9sm2720694a12.13.2026.12.11.21.23.42
        for <linux-usb@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 21:23:42 -0800 (PST)
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38699cf08dfso2289037eec.1
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 21:23:42 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFaWMFraHytPrL/NqBZeeyeFj+dt0iCWWByg8L3WkHq3kSjNTHhz+P59V8Zvr+NAJCTOVxuI7zi40s=@vger.kernel.org
X-Received: by 2002:a05:7300:d508:b0:387:51ce:d2df with SMTP id
 5a478bee46e88-389e36532f1mr4417710eec.26.1797053021480; Fri, 11 Dec 2026
 21:23:41 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAC=S1ng-ckoz7bzZ9dmhTedywigfSNVV8FH7FANMfM42Ka5ERA@mail.gmail.com>
 <20261212020031.798079-1-liujianfeng1994@gmail.com>
In-Reply-To: <20261212020031.798079-1-liujianfeng1994@gmail.com>
From: Fei Shao <fshao@chromium.org>
Date: Sat, 12 Dec 2026 13:23:03 +0800
X-Gmail-Original-Message-ID: <CAC=S1ngmTLsz7fLk4BVjWW+_VMA07nZeOBJOu9k378TpKZrtYQ@mail.gmail.com>
X-Gm-Features: Aa3M54rBFImIToUdZont4Cf2j2AXiQxmy4YEb-6ZsRykoqBkTeetwE_gEnrfNOk
Message-ID: <CAC=S1ngmTLsz7fLk4BVjWW+_VMA07nZeOBJOu9k378TpKZrtYQ@mail.gmail.com>
Subject: Re: [PATCH 2/4] usb: misc: onboard_usb_dev: Add Xiaomi Elish keyboard
 MCU support
To: Jianfeng Liu <liujianfeng1994@gmail.com>
Cc: alchark@flipper.net, chaoyi.chen@rock-chips.com, clamor95@gmail.com, 
	devicetree@vger.kernel.org, dmitry.baryshkov@oss.qualcomm.com, 
	gregkh@linuxfoundation.org, linux-arm-msm@vger.kernel.org, 
	linux-input@vger.kernel.org, linux-usb@vger.kernel.org, 
	lujianhua000@gmail.com, mka@chromium.org, rudi@heitbaum.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 10:00=E2=80=AFAM Jianfeng Liu <liujianfeng1994@gmai=
l.com> wrote:
>
> Hi Fei,
>
> On Thu, 10 Dec 2026 11:20:02 +0800, Fei Shao wrote:
> >> +#define VENDOR_ID_XIAOMI_PAD   0x3206
> >
> >Use VENDOR_ID_XIAOMI instead.
>
> There is already USB_VENDOR_ID_XIAOMI defined in hid-ids.h, and the value
> 0x2717 is used by Xiaomi[1]. The keyboard MCU is Nanosic WN8031F, and the
> vendor id 0x3206 is registered as:
> Hongkong Nano IC Technologies Co., Limited[2]. So shall we define the
> vendor as VENDOR_ID_NANOSIC?

Oh I see. Yes, please use _NANOSIC instead, since that is the actual vendor=
.

Regards,
Fei

>
> [1] https://the-sz.com/products/usbid/index.php?v=3D0x2717
> [2] https://the-sz.com/products/usbid/index.php?v=3D0x3206
>
> Best regards,
> Jianfeng
