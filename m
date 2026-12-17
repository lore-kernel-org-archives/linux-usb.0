Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797517528;
	b=MsNem9rn45diQ0w/up1MiXxaMfVIOHg3TQ5Mzg9kODkq188Cm+oXN2vujBo2QQs9dV4U
	 RgELEyON77GQL3WB770YEcjvMZe9oiK7cTo8Htx+CPl9TFBPc/kBzTq8ghhhjR+acXgWq
	 AZ37pLdw0PCCRL+HGgufy13jyjhH4f4blOkuIJPoK+6c4jZ7VCLNsQMpxeBkdHrpnyAtl
	 X+xhKB6ARhTBHW765wj1eLRdLalRXJjXBV5rzilzadOeaeJKDQZXqPQnGJhOYeZ5aBYQv
	 sqvt6+BFyVNG2o77CJG4kgv34LfMqwafD4nJEIGhmA9r6qwqkhYW4Ad5n6xPIHral4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:From:
	 In-Reply-To:References:MIME-Version:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=dWDq9mJ0yTbR+oph6KNjk+KG+kenffhM/f9foXQMqdc=;
	b=Ovlx0t7ExMThMd9UHzzB8M0wvZgw76NRVoUujeYZoMPHMQAzVy7O1VMxDPgDYJMG4Mq2
	 adeRvAKasWB6BAP7hRb6XQTeBoALjA1Y712hzQjke74ffO4QkvS+VOJwSpKAHRsASJLG0
	 Caj9jIGe4XcbXnq+RFDvUMpONgSoeCQ3QWAv3uWXt31gfU73UgJMv0t0qo3bM1aXWjlDD
	 tBFF+XcVilu5SHFeBM0T6P5ujoZpZf6ftjmqsR9O1tGcsqT1vZT/eBfPmdbGjorx4haP1
	 /2IZj5fyYXRtDrR8jS7DKQSi/7+c27WT9w8Dzy4zl8fSCKxbH6jbGqDD/nx1jLId4Tg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nhAC9fwZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5917C606A31D
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 14:25:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5917C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nhAC9fwZ
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-9245325b810so7298876d6.2
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 06:25:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797517527; cv=none;
        d=google.com; s=arc-20260327;
        b=cHNH9sbhVFoPK1xHjEC/1WkJsjMN5DiRETROZiWzuwDOxHMOvvV9iMO964M4FVRzzf
         5Btwk0WNyFrKNosPWvdJswnYnxwW4x7TfWx5VFiFWdV3l8P4YdnuXyJWz05i7Meoy4eS
         KZvnneqStOZ/2f3o9XHynFKGOj7DiPPYLlFf8Ph8WdmqJYf2zcW+pV9zUCj3kuSmZ+EK
         uJOdhRMRbxNuEpUqa2iyaPD1HZT7Mj+qBwejBTA8CpxSQqlTb2IF/it4sHNTE/8Gd50e
         aL35Ms4Qk2MkuT7Eq8u5nRBPmmHTe721arezvunOCTWhdWLeE87IUcniYso0jTErO2PL
         itRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=dWDq9mJ0yTbR+oph6KNjk+KG+kenffhM/f9foXQMqdc=;
        fh=OWXla/REEeDTyaIoiBtyV8OURaNs9+AqDlUfh5yVLD4=;
        b=d0OTyDbzXyYfqTWFdUwfkKu27RIRPdCq+K8/kX7ZKM1tsKAE9vEzFUHVfukI4xJ+bG
         fz+5vf+WpqUPxkHAu0ZhLD++Lm2PkBDhdY6p7rHyZQVExJv2Unym6BGz61NAvIk0w7F1
         gGz0i7XiXDVCXy58oj+/+dhcaTPXbJvy2isZ1N6jQwK4W3EJgRUHy+uBbww/QfFogJTm
         gOwo7Z/nmkxWAAPAyO21XU5c9yjyDo6UQhnBp3fJt1li1ljxURE3iS1CyJB/gnqIT2A+
         nkOaXIKGkr9MH4Y+7t8Ilwcrjk0yrolk+HEfosuamK9fGUrqveBk77xFNEqgEd5Fo+FM
         psEA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797517527; x=1798122327; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dWDq9mJ0yTbR+oph6KNjk+KG+kenffhM/f9foXQMqdc=;
        b=nhAC9fwZLegPF3IZJh+cjMRbRJHwgVV3yMTxCuaIr40DavMZQRiWoKw0ekIBlHekjj
         qAeRl+qnunKI51QYPSCHFSxjwEdgRBWeElaHx0OC80h/eV0cso21VOv+Er39zf47aDHC
         OssvlbVILO9F9Lbs9E63V66NmEUIiNczQWpXmo7FoQFrRFWxZHiK1HNCdo9WKuIz2aMz
         E/YdXpYAW7OYBU/3uxSK6ZecFtmuSaW0rBgRdXzbLyG/oHcdHgWBj3qDxi/SWZBHUVbh
         wiqoTf0MvzK39r9PAXFZgfMJ7WfbrpBHNm8e92+HnbyxXPyzhHiMAsge33yqo+sfcQlT
         Ut1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797517527; x=1798122327;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dWDq9mJ0yTbR+oph6KNjk+KG+kenffhM/f9foXQMqdc=;
        b=PEyrs0IMhp8OnT6FvF3rweK5pVcJgP3nW1E3YktRl8lE5ljmMx7AUF2lstwLMlB9IR
         s/GuC9ieGJfF+dfSAzmNpGxqjZPT4DKzhOhLlJdt3nGQ7yEsaQiOxyUNkrVvOGsx5xHQ
         4NTzKMS8PeaWY1qGS5LhMpkLZDaJ1EXNF7iQ2/VRFQZFtgqs6zwM8/TZa+nrz8qtJqPm
         ZZgDVV6Nr0Ei/6YUB0ua2hnN/62v2D/JzDV9QEBnklQPWJv7bMg0T5FBtt5wZu02pmwM
         xYI6gfoFtaEe603TKscBNULXqiXHrWGS8qDSfSYwPLlF/sMf9L6HH55YIRLC4l28nBIh
         joTg==
X-Gm-Message-State: AB4q+uGp1HC7PrGY0xJwKjClBEXhFeAjv0+nR+TE54t6VPFZY4ELLJvI
	ni/rjaQ6kHrk1yFr/hrMbHI0hU2EKe1Rxbqea5v4Y0Pf8mnV9zCiyxoRXlhElU7/cvy0Ull5f2B
	szn2fTo1Gq+MxNM3KSh4GO+gaOhI/4S8=
X-Gm-Gg: AZFdTZdfrCloiwq3HYQtN6ehQX5u5JdPCP5iBbrWLiTcmKN7U3l6my9BWc2OJBo0ead
	a7KJWaeM9lPn7yZizJ732eUfnMV1W5ktHxm33NTJIYWYLLraUq/jNN+fIRunn8L3nuurCjIvFYp
	p/u0YPqdfl4r4WRsYYlZxO0qqhFudYw2DkRY02Dn3ySeKEY+JmSzd+snqLNLfmofhUh4IG8BrEN
	2ouD4cGqEhXaZ/Wu4KV90Xt//0GjK6o8sQXTER9rI7gArzc1WKNm21xGaKuyWXPJubM0IGv+2bE
	1PEvvcPdQZ6kz1eIIlB1T9oHexEzDG1D+0qIQUQW4Gl3ayrJrHytTvzuhbqC5C3cxL6iBCUwsRY
	QmStnm/hbSx7vDE3VCILP83GCarRUdHi5QD1/IiBwxxTyxNR2hGNDBLug0g==
X-Received: by 2002:a05:6214:4a83:b0:923:f572:a1d6 with SMTP id
 6a1803df08f44-924535ec33cmr35455566d6.39.1797517527012; Thu, 17 Dec 2026
 06:25:27 -0800 (PST)
Received: from 738551468764 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 06:25:25 -0800
Received: from 738551468764 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 06:25:21 -0800
From: Dmitry Sergeevich <desmitry@gmail.com>
In-Reply-To: <9c83aad1-0c60-4d42-8f68-b7787ea1cf23@ya.ru>
References: <1c3f0582-4c92-41b3-a3db-5158661d4e1a@ya.ru> <701e5678-a992-45be-9be3-df68dfe14705@suse.com>
 <45655b89-14db-4cae-b92f-118b7cbd8586@ya.ru> <CAB6ZMDxrpiidWWaRKa4C1B5rOVJCR9b1oT0YjhB-=V-GCuoyow@mail.gmail.com>
 <9c83aad1-0c60-4d42-8f68-b7787ea1cf23@ya.ru>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 06:25:25 -0800
X-Gm-Features: Aa3M54rOfVDMTnigl_-CrLVbstqEpdPkR2Z8z1IVIG4dT_r3BZji0MwjBlNJT6A
Message-ID: <CAB6ZMDyXAwq9cnS3tfwyp07AnUL2-ijkX4WGCWCqu35+SLsNXQ@mail.gmail.com>
Subject: Re: cdc_ncm doesn't detect link unless ethtool is run (ASIX AX88179B)
To: WGH <da-wgh@ya.ru>, Oliver Neukum <oneukum@suse.com>
Cc: linux-usb@vger.kernel.org, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, 17 Dec 2026, WGH wrote:
> $ cat /sys/bus/usb/devices/4-1.2/power/control
> auto
> $ cat /sys/bus/usb/devices/4-1.2/power/runtime_status
> suspended
> $ ethtool enp6s0f4u1u2c3 > /dev/null 2>&1
> ## link also goes up
> $ cat /sys/bus/usb/devices/4-1.2/power/runtime_status
> active

Hi,

Thanks for checking. So it is the same on both machines: the adapter
is runtime suspended while there is no carrier, and the link comes up
once something resumes it.

Oliver, which fix would you prefer: usbnet holding a runtime PM
reference while the interface is up without a carrier, or disabling
autosuspend for this chip only? I can test a patch on my hardware.

Disclosure: an AI assistant (Claude Opus 5.5 in Claude Code) wrote
this mail. I approved the text.

Dmitry
