Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798409641;
	b=RI3oiFIOMuVD0UMdaVtEeYnqtadiXbPG62hN9pjgrk/qx5oeut/wqKN5uJTmexkFZY/V
	 j+e7ViPu/hoDBn86ImYcsuU07SFjtu7sKc89edBSqRVaoRvGXi6xKudJdoyXdHNlwgI2D
	 zAxut9PqVr/+gPyQ0ni+SW8YPjcSTOjPHrJw0vIgFzLKpjtDe3TQscbgTmC3LWEjLgpQR
	 GYpTe16OE90jYMYfbj2bmk+eTpSZoNRDQSapPw/ByWR27gBRiIpSe8w97N4ssyd4DhQ10
	 hhVbj9GA7ywVvGQEs883uveA4/FIjbqd52dnLZ+LbdwhH3v1KmYEyeAZaT9Q2jEk2BQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798409641;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=K9tMwnIsbdQBYvxpJm95xVBx5ch32Q6Jz3CfVVaFUDc=;
	b=pdZToTWrRk55dRomFNOz9lcLAVq0e51eG6JWMxVfyIUj2wvE/M6rILA9m9G6C0NgGJA2
	 kOfxXbeBUfVaBcaXtes+1UbXLinKTx+xdBwxGnQqjXS4fd0Xenr681Bj/TZPcd2QyEkNv
	 OhgjMExSOxn+WZaNWQ+3PMyGTWSIzU41OmridIT1JM44mT8lcdrLVvmbDdsrw5Em09Fb9
	 Xp7b0PnlwKnj77rmWk4WeWkKN8X5HFJSQmWjoYwiUZKWmeJ/YfoNH7maZBai0BLqo/D/z
	 2AeBz+3bFNQjQtbV8QBjO84jBuMOOXYJeRL1Hc9zX2G7i4huNCvavY0UkeYQNmAMiWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ImxSjZNI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41490606A32A
	for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 22:14:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41490606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ImxSjZNI
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-68226988f6cso2597545d50.2
        for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 14:14:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798409640; cv=none;
        d=google.com; s=arc-20260327;
        b=P1QSZqIQmetNwZYTY0GbF9yZH8Ia92Iut/ptbalY3LnAlUzvvy0evb2+Omacrj4Ilh
         q08MUgFEHb3rmNRPONuU89v1YzYz+pTHjC8nbkMdV29lvdVDv/4sLYWYPl9SHAapMVH4
         uMGjafPuWYwJklY2UnXhChy5kG6BXK2osvauoC+TZ9DMJImrTQZ/WKgR0FSaWSNgFho6
         ks4NH6EHtKpbz+avX5iSRVn7GBIYA1eGAXx7KihTYQ0p72NYPcV+GU8dWXQlX8lCG/NL
         CawcVas2RJxW4VS9t+VKmM9MsjizynbTadAr3ZzR/KMFomHqTxR5TCafMuV+RYeGkt3G
         x7lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=K9tMwnIsbdQBYvxpJm95xVBx5ch32Q6Jz3CfVVaFUDc=;
        fh=89ckEaYrYnk3lOq5D1eU5XVs5LytlZpTLMtYJZbsGbg=;
        b=L1Tn6IlySsAYbDxsGlltrTJ4POxxSVuCoY1kOWWF2ni198KrqnkazGc2RXzlIcNK+v
         tQOvd5P/h3F9wXSrDz3yKWqq8Otj/+fewAZOLNv1hVUkJTMH9WCbMFtekIJ2AgZp1rr9
         nQk/9nzMkLKAmbPhvv8KA6tOnHUBhUlaKpAsTQYEAq5Q0snKnLUFXVEyHL/R3j6okBw5
         gKXKk0ezqgGrIy/OafZtGSz3KOcANfUfoWsHMnxupsxHpIXcn8Tevzk4rAa8CjCDo+5y
         rMnmJ3jhjJsdOz9Vfzi/bn8lQ8XmngWYfCoLMbNRPs0lNypopQ52O6Yq/2h1+jb26rA4
         BjHg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798409640; x=1799014440; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=K9tMwnIsbdQBYvxpJm95xVBx5ch32Q6Jz3CfVVaFUDc=;
        b=ImxSjZNIQjsyOJ5qpGWgzBbRK838t5Ibn2gF5goNMaSXkZFjwgKxxIjivffbszfXbS
         KLGp+1UY1GPDQeRmQ/yuO9thgm6ytxv1ExCmW/NrUNeUao+/9StIVd/GOD2BmDaVPUFJ
         KdqCo2LIkY4g+VqasFB0J543KzSn7WZ7TlMi80mVhzgAjQRoEv6uTJTfH/0UoJjcXyyp
         Ig8ki/7axNPQzwEFqZCAAdYafjBx3kFF44dJ82AmUEauXCg8mntFWqBcDR62ysPO3hcq
         2F4fxJwTgmEWioTpwOd3o0YfdGphwVorXRWwHHXxeTPsbcKog7eEygztsO5Ozq2b3Jtm
         DcuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798409640; x=1799014440;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K9tMwnIsbdQBYvxpJm95xVBx5ch32Q6Jz3CfVVaFUDc=;
        b=P+suYeXNs2s84IHtXYywF3Witafj3gnysjhIQ4M2DVCJzItthgUtjqzog4HrtfgFAw
         O3ZhElwEIMM1MAaNxBBCXpUT/jI06CjkI8mACLj7xptUJ2DZY/QQp+AmrkHfU4N3eI2v
         4nZIbFKsRtmE5ljiiUAOyhTZXZWbUqyxKV9VLN+fiHwXFWqPRmFn3lim6PGeaDuWNcpL
         DVIipfS0cV9juJyhUtmC6K4V9QqOrSt1jnm/QrSK9ZaFl6gLr/attg19p2siI8b6TLKg
         kOB5wF6QOAi6Hu/arjFnznvStEfhfogYYXGFpvNZ/EsHSgnetQ3DF8IjEvlWtqxTczMs
         L2VQ==
X-Forwarded-Encrypted: i=1; AL+hErF3Djf2KhddO8IskZ7u70CN9NughJEH5IGfuN503B0DCHD+/TSDaNGalmk7BLIfFZWNpJNy9+5gtQk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6tZnKBz41iBGL7Y7jo+D7B2m08Bq3VOiU1K1xafKlUDLq8mMP
	A6XGQRK0PLSON924+VNsI5vyQGp7Pt+pJ/22i8QfD+cu7o/qecTesgea5a2cwHnOIYgi7qM/CUQ
	NM9BrbJKOD4wEt0/tInIa48HjDWlGM9ZLhlHaDg==
X-Gm-Gg: AZFdTZcV9UD/kThXmZDtqNS47FW6aCCFoGhoQWJKBTGiePlORmSxDYQ6q3SdUMNhNaq
	0yr4gY2amEeitpWXZYt2vB6LD3Fc3MU6ij4AY/ONpgT+V+1kRWBeLYvRbJFtT7ESZbH88gkSi0u
	GCV68rxw8ADKm0ZmoMorcrpamNWmEpmPOi3ERD855X7tzzXE4/Q/M+/ijQoTw2IdfCEepH7CzTH
	PfvAXh06Irk7gB0OprWvp6NMO0Jm8EuvkcBjs/f0+GApMLeubWOrlfutM8PCTtpgEReuGiz2pCR
	BFt//AjxbOKBD9En2w4utDZhZ4D9/SXYGDt2U9kMqEAuDWIWMP7CV/ii2kz23IyCZ5ruqwlVBf6
	kvqPrWzD5VM9JPyWiWGvQwqrwci+wRzOV987tnGwZwW3PKmJWu+vm2vuyYMFrcQnJFfginhow0S
	e27pR7nbAdnsmNWkTnHFlHqHan4fVe6Brt8Xrm
X-Received: by 2002:a05:690e:4804:b0:682:2a6b:33f9 with SMTP id
 956f58d0204a3-6822a6b3a6cmr1675873d50.37.1798409640338; Sun, 27 Dec 2026
 14:14:00 -0800 (PST)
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
 <20261215-musb-sunxi-unbind-v3-1-b3c338e97f5f@gmail.com> <sashiko-outbox-270100@kernel.org>
 <CANxy8yTQMV1n8Qnx4Du-QnsHhxvQQKkeYMsFYvSdqCCoBcfNDQ@mail.gmail.com> <2026121759-carat-promoter-daf9@gregkh>
In-Reply-To: <2026121759-carat-promoter-daf9@gregkh>
From: Rajan Yadav <rajanyadav0307@gmail.com>
Date: Sun, 27 Dec 2026 16:13:49 -0600
X-Gm-Features: Aa3M54q3zOkj9udySfCxCD1Uq6qnenENGvcNvtqw6B3qCjjB39ttUO5yBYCtmyM
Message-ID: <CANxy8yTzXOEh7KwHrvca+2t0zaOL0pWQaRhPcOC2L5LVajjk4w@mail.gmail.com>
Subject: Re: [PATCH v3 1/3] usb: musb: sunxi: Unregister the generic PHY after
 dropping its reference
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: sashiko-reviews@lists.linux.dev, linux-usb@vger.kernel.org, 
	linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> Fix it up properly please.

Done in v4. It moves usb_phy out of struct sunxi_glue into a local
variable in probe(), and adds the second Fixes tag:

https://patch.msgid.link/20261218-musb-sunxi-unbind-v4-1-4c3edb431010@gmail=
.com

v4 is only this patch. I will send the other two later as a separate
series.

Thanks,
Rajan Y.

On Thu, Dec 17, 2026 at 9:06=E2=80=AFAM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> On Tue, Dec 15, 2026 at 08:27:05AM -0600, Rajan Yadav wrote:
> > > Should the Fixes tag reference 744543c599c4 ("usb: musb: sunxi: Add s=
upport
> > > for the Allwinner sunxi musb controller") instead?
> >
> > The unbind crash is a regression from 498dbd9aea20. From 6ed05c68cbca
> > (v4.14) until 498dbd9aea20, sunxi_musb_exit() released the PHY
> > reference, so unbinding the glue did not hit this use-after-free.
> > 498dbd9aea20 removed that, and a bisect lands on it.
> >
> > You are right that the probe error path is older: it has had the wrong
> > order since 744543c599c4. If there is a v4, I will add a second Fixes
> > tag for it. The maintained stable trees have both commits, so they get
> > the patch either way.
> >
> > > Can the usb_phy field now be removed from struct sunxi_glue?
> >
> > Yes, it is only used in probe now. I kept it so this stable fix stays
> > small, like the mediatek fix 9e849380e3f8, which also kept its field.
> > It can be removed in a later cleanup.
>
> Fix it up properly please.
