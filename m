Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796347474;
	b=NbU0ag4OrvT/o2sKhkwQiz2N/mmSy/ma++sGtH0JymdgBQgmtW3dkpWDnc+Yk4P/5zfm
	 loamdSsZlOJc/2lXNfLKdms7DSgMgx6wfHzL3RJGO4fMUmvu0hWi69BW9L4AqEUXJfpUe
	 toO6U+f/s03ThT3w/vlueqQq8NSVR69sHZ8WWeevZtqm1ed2LSb+An++VyZ1ntykH2eFC
	 eGtumjsaAwLOnnW62JVhO5aK6npqvb7ZDRRYA4NJmqE1POWv8/heRwvMiNOSJEOY4AMKr
	 wtrPiTnJM1I+izAgLdECUyRtvPttjCJvGBQGW3yeQijJYUl0megXnyAhnBNVg2mUH/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796347474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gRmu5YgBUjfjnoop0lKEzh2O032NTUA+Q6VDhnXm+uw=;
	b=w5MF4IL87/JFlmWJ7TGu3MAMw7VkyOmbG86ohsF9vrcB79PjX4x5J0gi2B1y6L62hnwZ
	 hdw+5ZOnM60axFlu2f64WwOM+HZP3X9FzWmmsms//NU11iPZRndnvQ8/UWMNEOiSaVhks
	 j+3zKYCO3JrJ1DYtscDOTkuUGlXM1rzLQ88U1+MkrBBSDkgJ33zF7WqBPnxzPjM3pdUAU
	 niJZkBTsalm+97I1ACxSfBD4ZIjgNjPENmxaJauc2/b/PINdcIcUpoYdhKIWRNNS1KPXZ
	 oTOu+NhRXEf+oEPXqCpt706Qj2h+GCj/YQ5Zvrjh8s5eoSe2hnS/ZKOwb/iMRraQYGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Wdb8ZSvE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C2E1606A32C
	for <linux-usb@vger.kernel.org>; Fri,  4 Dec 2026 01:24:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C2E1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Wdb8ZSvE
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so2962545e9.2
        for <linux-usb@vger.kernel.org>; Thu, 03 Dec 2026 17:24:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796347472; cv=none;
        d=google.com; s=arc-20260327;
        b=nfhSq8idq19zc7Vzab/7GVJ6CsTLc2jfFv1iAAvcnJEqmsjVBdEGUgZWB2PnElFKcs
         DzIi+PluXgHl04KJ7jF3sJyH/BRXn93J3+64KA3XrXuNh1bN7VLB/sVCSaKPlfAZKDzw
         XDek1yAH4BtumL05cPP9Vc2xsZldVvISPJpV7PPnlBvfdzpZOCCIVaeE6U8f2VXPujQb
         2SnmFxlahpjjAVZjY53EwOl/o8wgekPaGvBBvEo9isfMD/N2KMpC6eb4MwmC7TQQUnXk
         YBOHolZ75hKfSa193J4eZLM2KO8hu3h8e+pNZqJnnoDSaamVT+rJ2QTSHXndKokbvwej
         MABA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gRmu5YgBUjfjnoop0lKEzh2O032NTUA+Q6VDhnXm+uw=;
        fh=BFfFJqUfFb16qgsFP0T2RrKppS+SuUbrJGB6El6hJrg=;
        b=qE+Kt0RA/6Fy+eW4GZfZiZjH+dI2PDvvlFLYT6JqfdCcLMFsds5iPtcdEdPZgeILz4
         mxvG8eQoMvgO5/70iYzxy3v8BklMP2ulCWA2Fmes5RN7JHyqUky8Ox+QHevmlnlGfcGc
         1yPt4OqjKD0hp9Law2DS5+2ZNE22TQ9DToOBdV5fOfYp4+T8Pb+FAdWXBTpkWN70ezeh
         dweCer6Z9Q577/6zwLFD39WiAOijZQGit1ak2OWAslXyF0KMpfD/Bor4sB5Pyb017u+3
         O67nsNpmR/RPKCzW20AmXlZH3y1sDI7WyGGHUFWBxPyUx8RT1Xn+5kWN93O26yhRoVJ7
         2nog==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796347472; x=1796952272; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gRmu5YgBUjfjnoop0lKEzh2O032NTUA+Q6VDhnXm+uw=;
        b=Wdb8ZSvEELZMg5QKdMaEtoWRgzRmhGwdtZZfzDq26g7U+bGBPo1miTLhXMKDdIIQM0
         lNyMoYtsDco+LpUOBe966/TTjtIUfP4AoAp+ax82i3g/2Wb/b0WeKdFbXbf05HwpGUBr
         NMsit03IuFmpSA7gW/13yuvy6MQLB/YYD8Ujf4I9QcZ/rSRvGkzbzH2KZaaq7T29afb3
         LGtsG/xo3J+humaUEUe7R+8Bj2X5spLo3ROe15hcCiX4aJTGE+A0QKXaHtuxMngYVFNp
         SjkSYhtXkem2HQAfaIJPUltSfNLpNNfAhbBP8yMoZR33HCGSKgqNMe3BgaKpGFiGaSrH
         25Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796347472; x=1796952272;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gRmu5YgBUjfjnoop0lKEzh2O032NTUA+Q6VDhnXm+uw=;
        b=OfMCVk5wqZnM6zdXgBZvvI+MmOYZCdPbRxBH8Zq2MqJug7XxXaBMcA3CcBfclUi7kv
         NKibm1VT4VIRqtwiCSzUPbRyktPF6MPeOJKRQtRkGUtZlmHWmM8guXKTYS7ehbLX2IvF
         B/3pkubiCkkPbUM9dWYNE5s8oWeaoPw4Rve4tBfTSVKy223DptsIY0Nnb3gZ0FdE5kaR
         zQxiHVBj7qstJ+CsxCDbMpUvmMVVFp9CwufSPgkjWNaRLUMJ0eCvDcwOEIYXTF/y4ZuY
         dnlk2o1y6vk8S4orqwWQaoQgju/dHHMo7ShcSgWt7beJJ3RuOnNYWd7cpG1mpZU11QPe
         zRJQ==
X-Forwarded-Encrypted: i=1; AL+hErFJ5SZja7bfN+5tr11ly/Sb7TG+fawxklAfw4BXoTqkRWm+VDBvmm9Nx/MaKavYmfKFJ0xd3UiHKHk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/3QUGU+BmnRQHxaptZFocq1gAXpXioVsnLnRp5m4gka74mRhc3
	sBryX09fqZ5skvNxYkVmJXMZ/PT7XZOU9sH734as2R5dtNe4pf1YN3NCZVhVJ+WGxaMKp6/sRTG
	vhzdNAAws3bUycL+g2WLLZxiikXl2Z+uYmZ6562Re
X-Gm-Gg: AZFdTZdR8BvMp3UxErmIen/pHzw4kkC50NFRwhPNNGwdCtAFL4Vpnt5EN/TL79I5vg8
	ZVXitEO8DSX4uKXrBnE1tq8nsbTaisE2eWNvvZtipf2dSFil+wwbUSAuUbEaD37BVNFU9J8lVhl
	WGArqHyC1w23/Gq3DPQUEmbXcH3IXM1RGifOYByYtI6xw+z75+ViLq9F4j4nYP8dE7bnPr0jm0Z
	Mr2KeGAuUj+aiW4EHrT1aouM/zBulD3SBZKls6UtJLU94C5q0nm1iPYNMEv+j3IKqzUk0IV4VDk
	VdvOmoSVnqOYuNzp0J3MM+vqY7tGi+4oD42wUjfDY5mqixFMdCwCblO2gk3r+Y7drTkQMNgOUvJ
	Va8I3Ff2h1V9do7Q9AnhY/NDrfYAmGTKQpAsVxJo7SfuiXvfYkzpX4GpZV0iC+GUCMtvCnev+CG
	RMJrwWur13lTfx
X-Received: by 2002:a05:600c:c163:b0:4a3:5aee:2c25 with SMTP id
 5b1f17b1804b1-4bbeb8d09d6mr7011035e9.31.1796347472184; Thu, 03 Dec 2026
 17:24:32 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202220649.4142702-1-jthies@google.com> <CAMMMRMd9wZofErR_E8B+TTLpnD6_YjmC2tmyJQnqwi03201Muw@mail.gmail.com>
In-Reply-To: <CAMMMRMd9wZofErR_E8B+TTLpnD6_YjmC2tmyJQnqwi03201Muw@mail.gmail.com>
From: Jameson Thies <jthies@google.com>
Date: Thu, 3 Dec 2026 17:24:21 -0800
X-Gm-Features: Aa3M54pdvZznwYJZGbSrQyjz1xP9Ya8CyCwpiQ1E_lDn4ixGPG0a-m9tNXfJnR8
Message-ID: <CAMFSARfuXaGMi5RLpLccB0gh+ZQQY27Ot3CoSqFszxSLynETsA@mail.gmail.com>
Subject: Re: [PATCH v1] usb: typec: ucsi: Enable notifications before
 registering connectors
To: Andrei Kuchynski <akuchynski@chromium.org>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Benson Leung <bleung@chromium.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Andrei,

> I wonder, could the compiler or processor reorder these two assignment
> operations.
> Perhaps it would be better to perform the ucsi->ntfy assignment
> later =E2=80=94 after `mutex_unlock()`?

Thanks, this is a good catch. I'm about to send v2, which gates early
events on ucsi->connector using
smp_store_release()/smp_load_acquire(), similar to the review bot's
suggestion. This should resolve the ordering issue.

- Jameson
